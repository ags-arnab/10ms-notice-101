import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/error/app_failure.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/expanded_notice_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/filtered_notices_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_failure_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_filter_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_undo_provider.dart';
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
  container.listen(noticeUndoProvider, (_, _) {});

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

  test('a category filter shows only that category', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();

    container.read(noticeFilterProvider.notifier).select(.exams);
    expect(container.read(filteredNoticesProvider).value, [unreadNotice]);

    container.read(noticeFilterProvider.notifier).select(.general);
    expect(container.read(filteredNoticesProvider).value, [readNotice]);
    expect(container.read(unreadCountProvider), 2);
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
    expect(
      container.read(noticeFailureProvider),
      isA<MarkReadFailure>().having((f) => f.id, 'id', unreadNotice.id),
    );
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
    container.listen(noticeFailureProvider, (_, failure) {
      if (failure is! MarkReadFailure) return;

      reported.add(failure.id);
      container.read(noticeFailureProvider.notifier).clear();
    });
    final notifier = container.read(noticesProvider.notifier);

    await notifier.markRead(unreadNotice.id);
    await notifier.markRead(unreadNotice.id);

    expect(reported, [unreadNotice.id, unreadNotice.id]);
  });

  test('mark all read clears the count', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();

    final save = container.read(noticesProvider.notifier).markAllRead();
    expect(container.read(unreadCountProvider), isNull);
    await save;

    expect(container.read(unreadCountProvider), isNull);
    expect(repository.markAllReadCount, 1);
  });

  test('a failed mark all read restores the same notices', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    final notifier = container.read(noticesProvider.notifier);
    await notifier.markRead(unreadNotice.id);
    repository.shouldFail = true;

    await notifier.markAllRead();

    expect(isRead(container, unreadNotice.id), isTrue);
    expect(isRead(container, otherUnreadNotice.id), isFalse);
    expect(container.read(noticeFailureProvider), isA<MarkAllReadFailure>());
  });

  test('a second mark all read while saving sends one request', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    final notifier = container.read(noticesProvider.notifier);

    await Future.wait([notifier.markAllRead(), notifier.markAllRead()]);

    expect(repository.markAllReadCount, 1);
  });

  test('a refresh during a save keeps the notice read', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    final notifier = container.read(noticesProvider.notifier);
    final gate = Completer<void>();
    repository.saveGate = gate;

    final save = notifier.markRead(unreadNotice.id);
    await notifier.refresh();
    expect(isRead(container, unreadNotice.id), isTrue);

    gate.complete();
    await save;
    expect(isRead(container, unreadNotice.id), isTrue);
  });

  test('a save after a failed refresh keeps the error state', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    final notifier = container.read(noticesProvider.notifier);
    repository.shouldFail = true;
    await notifier.refresh();

    await notifier.markRead(unreadNotice.id);

    expect(container.read(noticesProvider), isA<AsyncError<List<Notice>>>());
    expect(repository.markReadCount, 0);
  });

  test('swiping a read notice marks it unread and offers undo', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();

    container.read(noticesProvider.notifier).swipe(readNotice);

    expect(isRead(container, readNotice.id), isFalse);
    await pumpEventQueue();
    expect(repository.markUnreadCount, 1);
    expect(
      container.read(noticeUndoProvider),
      isA<NoticeReadChange>()
          .having((change) => change.id, 'id', readNotice.id)
          .having((change) => change.isRead, 'isRead', isFalse),
    );
  });

  test('a failed swipe rolls back and reports it', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    repository.shouldFail = true;

    container.read(noticesProvider.notifier).swipe(readNotice);
    expect(isRead(container, readNotice.id), isFalse);
    await pumpEventQueue();

    expect(isRead(container, readNotice.id), isTrue);
    expect(container.read(noticeUndoProvider), isNull);
    expect(
      container.read(noticeFailureProvider),
      isA<SetReadFailure>()
          .having((failure) => failure.id, 'id', readNotice.id)
          .having((failure) => failure.isRead, 'isRead', isFalse),
    );
  });

  test('undo sends the opposite change and offers nothing more', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    final notifier = container.read(noticesProvider.notifier);
    notifier.swipe(unreadNotice);
    await pumpEventQueue();
    container.read(noticeUndoProvider.notifier).clear();

    await notifier.setRead(unreadNotice.id, isRead: false, offersUndo: false);

    expect(isRead(container, unreadNotice.id), isFalse);
    expect(repository.markReadCount, 1);
    expect(repository.markUnreadCount, 1);
    expect(container.read(noticeUndoProvider), isNull);
  });

  test('swiping an open notice to unread closes it', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    final notifier = container.read(noticesProvider.notifier);
    notifier.toggle(readNotice);
    expect(container.read(expandedNoticeProvider), readNotice.id);

    notifier.swipe(readNotice);

    expect(container.read(expandedNoticeProvider), isNull);
  });

  test('a refresh during an unread save keeps the notice unread', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    final notifier = container.read(noticesProvider.notifier);
    final gate = Completer<void>();
    repository.saveGate = gate;

    notifier.swipe(readNotice);
    await notifier.refresh();
    expect(isRead(container, readNotice.id), isFalse);

    gate.complete();
    await pumpEventQueue();
    expect(isRead(container, readNotice.id), isFalse);
  });

  test('mark all read leaves a later swipe to unread alone', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    final notifier = container.read(noticesProvider.notifier);
    final gate = Completer<void>();
    repository.saveGate = gate;

    unawaited(notifier.markAllRead());
    notifier.swipe(readNotice);
    gate.complete();
    await pumpEventQueue();

    expect(isRead(container, readNotice.id), isFalse);
    expect(isRead(container, unreadNotice.id), isTrue);
    expect(container.read(noticesProvider).value, repository.notices);
  });

  test('a swipe to unread that lands before mark all ends read', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    final notifier = container.read(noticesProvider.notifier);
    final gate = Completer<void>();
    repository.saveGate = gate;

    notifier.swipe(readNotice);
    unawaited(notifier.markAllRead());
    expect(isRead(container, readNotice.id), isFalse);
    gate.complete();
    await pumpEventQueue();

    expect(isRead(container, readNotice.id), isTrue);
    expect(container.read(noticesProvider).value, repository.notices);
  });

  test('opening a notice during an unread save marks it read after', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    final notifier = container.read(noticesProvider.notifier);
    final gate = Completer<void>();
    repository.saveGate = gate;

    notifier.swipe(readNotice);
    notifier.toggle(readNotice.copyWith(isRead: false));
    expect(repository.markReadCount, 0);

    gate.complete();
    await pumpEventQueue();

    expect(container.read(expandedNoticeProvider), readNotice.id);
    expect(isRead(container, readNotice.id), isTrue);
    expect(repository.markReadCount, 1);
    expect(container.read(noticeUndoProvider), isNull);
    expect(container.read(noticesProvider).value, repository.notices);
  });

  test('a failed swipe to read closes a card opened meanwhile', () async {
    final container = buildContainer(repository);
    await pumpEventQueue();
    final notifier = container.read(noticesProvider.notifier);
    repository.shouldFail = true;

    notifier.swipe(unreadNotice);
    notifier.toggle(unreadNotice.copyWith(isRead: true));
    expect(container.read(expandedNoticeProvider), unreadNotice.id);
    await pumpEventQueue();

    expect(isRead(container, unreadNotice.id), isFalse);
    expect(container.read(expandedNoticeProvider), isNull);
  });
}
