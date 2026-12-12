import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/error/app_failure.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/expanded_notice_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/filtered_notices_provider.dart';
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

  return container;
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
}
