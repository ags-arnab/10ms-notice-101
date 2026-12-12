import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/debug/fail_next_call_provider.dart';
import 'package:notice_101/core/error/app_failure.dart';
import 'package:notice_101/core/utils/api_endpoints.dart';
import 'package:notice_101/core/utils/app_assets.dart';
import 'package:notice_101/core/utils/storage_keys.dart';
import 'package:notice_101/features/notices/data/mock/mock_notice_adapter.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/data/sources/notice_local_source.dart';
import 'package:notice_101/features/notices/data/sources/notice_remote_source.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

Future<NoticeRepositoryImpl> buildRepository({
  bool isOffline = false,
  bool Function()? shouldFail,
  DateTime Function()? now,
}) async {
  final preferences = await SharedPreferencesWithCache.create(
    cacheOptions: const SharedPreferencesWithCacheOptions(
      allowList: {StorageKeys.readFlags},
    ),
  );
  final local = NoticeLocalSource(prefs: preferences);
  final dio = Dio(BaseOptions(baseUrl: ApiEndpoints.baseUrl))
    ..httpClientAdapter = MockNoticeAdapter(
      loadSeed: File(AppAssets.mockNotices).readAsString,
      savedReadFlags: local.readFlags,
      isOffline: () async => isOffline,
      shouldFail: shouldFail ?? () => false,
      delay: Duration.zero,
      now: now ?? DateTime.now,
    );

  return NoticeRepositoryImpl(
    remote: NoticeRemoteSource(dio: dio),
    local: local,
  );
}

void main() {
  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
  });

  test('returns 12 notices', () async {
    final repository = await buildRepository();

    expect(await repository.getNotices(), hasLength(12));
  });

  test('a link in the payload reaches the notice', () async {
    final repository = await buildRepository();

    final notices = await repository.getNotices();

    expect(notices.where((notice) => notice.link != null), hasLength(2));
  });

  test('the unread filter returns only unread notices', () async {
    final repository = await buildRepository();

    final notices = await repository.getNotices(filter: .unread);

    expect(notices, isNotEmpty);
    expect(notices.every((notice) => !notice.isRead), isTrue);
  });

  test('a notice marked read comes back read', () async {
    final repository = await buildRepository();
    final unread = (await repository.getNotices()).firstWhere(
      (notice) => !notice.isRead,
    );

    await repository.markRead(unread.id);

    final notices = await repository.getNotices();
    expect(notices.firstWhere((n) => n.id == unread.id).isRead, isTrue);
  });

  test('read state survives a restart', () async {
    final repository = await buildRepository();
    final unread = (await repository.getNotices()).firstWhere(
      (notice) => !notice.isRead,
    );
    await repository.markRead(unread.id);

    final restarted = await buildRepository();

    final notices = await restarted.getNotices();
    expect(notices.firstWhere((n) => n.id == unread.id).isRead, isTrue);
  });

  test('a notice marked unread stays unread after a restart', () async {
    final repository = await buildRepository();
    final read = (await repository.getNotices()).firstWhere(
      (notice) => notice.isRead,
    );
    await repository.markUnread(read.id);

    final notices = await repository.getNotices();
    expect(notices.firstWhere((n) => n.id == read.id).isRead, isFalse);

    final restarted = await buildRepository();

    final reloaded = await restarted.getNotices();
    expect(reloaded.firstWhere((n) => n.id == read.id).isRead, isFalse);
  });

  test('mark all read leaves nothing unread, also after a restart', () async {
    final repository = await buildRepository();
    await repository.getNotices();

    await repository.markAllRead();

    expect(await repository.getNotices(filter: .unread), isEmpty);
    final restarted = await buildRepository();
    expect(await restarted.getNotices(filter: .unread), isEmpty);
  });

  test('the fail switch fails one call, then recovers', () async {
    final container = ProviderContainer.test();
    final failSwitch = container.read(failNextCallProvider.notifier);
    final repository = await buildRepository(shouldFail: failSwitch.consume);

    failSwitch.arm();

    await expectLater(repository.getNotices(), throwsA(isA<ServerFailure>()));
    expect(await repository.getNotices(), hasLength(12));
  });

  test('no connection gives a network failure', () async {
    final repository = await buildRepository(isOffline: true);

    await expectLater(repository.getNotices(), throwsA(isA<NetworkFailure>()));
  });

  test('a time ahead of the clock is yesterday, newest comes first', () async {
    final noon = DateTime(2026, 12, 12, 12);
    final repository = await buildRepository(now: () => noon);

    final notices = await repository.getNotices();

    expect(notices.first.publishedAt, DateTime(2026, 12, 12, 11, 59, 59));
    expect(notices.last.publishedAt, DateTime(2026, 12, 11, 13, 10));
  });
}
