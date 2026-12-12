import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/error/app_failure.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/expanded_notice_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/filtered_notices_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_failure_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_filter_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/unread_count_provider.dart';

import '../../../helpers/fake_notice_repository.dart';
import '../../../helpers/notice_fixtures.dart';

ProviderContainer buildContainer(FakeNoticeRepository repository) {
  final container = ProviderContainer.test(
    retry: (_, _) => null,
    overrides: [noticeRepositoryProvider.overrideWithValue(repository)],
  );
  container.listen(filteredNoticesProvider, (_, _) {});
  container.listen(unreadCountProvider, (_, _) {});
  container.listen(noticeFailureProvider, (_, _) {});

  return container;
}

bool isRead(ProviderContainer container, String id) {
  final notices = container.read(noticesProvider).value ?? const <Notice>[];

  return notices.firstWhere((notice) => notice.id == id).isRead;
}

void main() {
  late FakeNoticeRepository repository;

  setUp(() {
    repository = FakeNoticeRepository(
      notices: [unreadNotice, otherUnreadNotice, readNotice],
    );
  });

  test('loads the list', () async {
    final container = buildContainer(repository);

    expect(
      container.read(filteredNoticesProvider),
      isA<AsyncLoading<List<Notice>>>(),
    );
    await pumpEventQueue();

    expect(container.read(filteredNoticesProvider).value, repository.notices);
  });

  test('the unread filter and the count agree', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();

    container.read(noticeFilterProvider.notifier).select(.unread);

    final unread = container.read(filteredNoticesProvider).value;
    expect(unread, [unreadNotice, otherUnreadNotice]);
    expect(container.read(unreadCountProvider), unread?.length);
  });

  test('the open notice stays visible under the unread filter', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();

    container.read(noticeFilterProvider.notifier).select(.unread);
    container.read(expandedNoticeProvider.notifier).toggle(readNotice.id);

    expect(container.read(filteredNoticesProvider).value, repository.notices);
  });

  test('a failed load gives one error, then retry reloads', () async {
    repository.shouldFail = true;
    final container = buildContainer(repository);
    await Future<void>.delayed(const Duration(milliseconds: 500));

    final failed = container.read(filteredNoticesProvider);
    expect(failed, isA<AsyncError<List<Notice>>>());
    expect(failed.error, isA<ServerFailure>());
    expect(repository.fetchCount, 1);

    repository.shouldFail = false;
    final retry = container.read(noticesProvider.notifier).retry();
    expect(
      container.read(filteredNoticesProvider),
      isA<AsyncLoading<List<Notice>>>(),
    );
    await retry;

    expect(container.read(filteredNoticesProvider).value, repository.notices);
  });

  test('refresh keeps the list on screen while it reloads', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();

    repository.notices = [readNotice];
    final refresh = container.read(noticesProvider.notifier).refresh();
    expect(
      container.read(filteredNoticesProvider),
      isA<AsyncData<List<Notice>>>(),
    );
    await refresh;

    expect(container.read(filteredNoticesProvider).value, [readNotice]);
    expect(container.read(unreadCountProvider), isNull);
  });

  test('opening an unread notice marks it read at once', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();

    container.read(noticesProvider.notifier).toggle(unreadNotice);

    expect(container.read(expandedNoticeProvider), unreadNotice.id);
    expect(isRead(container, unreadNotice.id), isTrue);
    expect(container.read(unreadCountProvider), 1);
  });

  test('a failed save rolls back, closes the card and reports it', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    repository.shouldFail = true;

    container.read(noticesProvider.notifier).toggle(unreadNotice);
    expect(isRead(container, unreadNotice.id), isTrue);
    await pumpEventQueue();

    expect(isRead(container, unreadNotice.id), isFalse);
    expect(container.read(unreadCountProvider), 2);
    expect(container.read(expandedNoticeProvider), isNull);
    expect(container.read(noticeFailureProvider), unreadNotice.id);
  });

  test('a second call while saving sends one request', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    final notifier = container.read(noticesProvider.notifier);

    await Future.wait([
      notifier.markRead(unreadNotice.id),
      notifier.markRead(unreadNotice.id),
    ]);

    expect(repository.markReadCount, 1);
  });

  test('the same notice can fail and report twice', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    repository.shouldFail = true;
    final reported = <String>[];
    container.listen(noticeFailureProvider, (_, id) {
      if (id == null) return;

      reported.add(id);
      container.read(noticeFailureProvider.notifier).clear();
    });
    final notifier = container.read(noticesProvider.notifier);

    await notifier.markRead(unreadNotice.id);
    await notifier.markRead(unreadNotice.id);

    expect(reported, [unreadNotice.id, unreadNotice.id]);
  });
}
