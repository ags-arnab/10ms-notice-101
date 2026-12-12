import 'dart:async';

import 'package:notice_101/core/error/app_failure.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/expanded_notice_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_failure_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_provider.g.dart';

@riverpod
class NoticesNotifier extends _$NoticesNotifier {
  final _saving = <String>{};

  @override
  Future<List<Notice>> build() {
    return ref.watch(noticeRepositoryProvider).getNotices();
  }

  Future<void> refresh() async {
    final result = await AsyncValue.guard(
      ref.read(noticeRepositoryProvider).getNotices,
    );
    if (!ref.mounted) return;

    state = result;
  }

  Future<void> retry() {
    state = const AsyncLoading();

    return refresh();
  }

  void toggle(Notice notice) {
    ref.read(expandedNoticeProvider.notifier).toggle(notice.id);
    if (!notice.isRead) unawaited(markRead(notice.id));
  }

  void reopen(String id) {
    ref.read(expandedNoticeProvider.notifier).open(id);
    unawaited(markRead(id));
  }

  Future<void> markRead(String id) async {
    final notices = state.value;
    if (notices == null || _saving.contains(id)) return;
    if (notices.any((notice) => notice.id == id && notice.isRead)) return;

    _saving.add(id);
    state = AsyncData(_withRead(notices, id, isRead: true));
    try {
      await ref.read(noticeRepositoryProvider).markRead(id);
    } on AppFailure {
      if (!ref.mounted) return;

      state = AsyncData(_withRead(state.value ?? notices, id, isRead: false));
      ref.read(expandedNoticeProvider.notifier).close(id);
      ref.read(noticeFailureProvider.notifier).report(id);
    } finally {
      _saving.remove(id);
    }
  }

  List<Notice> _withRead(
    List<Notice> notices,
    String id, {
    required bool isRead,
  }) => [
    for (final notice in notices)
      notice.id == id ? notice.copyWith(isRead: isRead) : notice,
  ];
}
