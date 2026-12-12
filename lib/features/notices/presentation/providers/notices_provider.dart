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

  List<Notice>? get _loaded => switch (state) {
    AsyncData(:final value) => value,
    _ => null,
  };

  @override
  Future<List<Notice>> build() {
    return ref.watch(noticeRepositoryProvider).getNotices();
  }

  Future<void> refresh() async {
    final result = await AsyncValue.guard(
      ref.read(noticeRepositoryProvider).getNotices,
    );
    if (!ref.mounted) return;

    state = result.whenData(
      (notices) => _withRead(notices, _saving, isRead: true),
    );
  }

  Future<void> retry() {
    state = const AsyncLoading();

    return refresh();
  }

  void toggle(Notice notice) {
    final isOpening = ref.read(expandedNoticeProvider) != notice.id;
    ref.read(expandedNoticeProvider.notifier).toggle(notice.id);
    if (isOpening && !notice.isRead) unawaited(markRead(notice.id));
  }

  void reopen(String id) {
    if (_loaded == null) return;

    ref.read(expandedNoticeProvider.notifier).open(id);
    unawaited(markRead(id));
  }

  Future<void> markRead(String id) async {
    final notices = _loaded;
    if (notices == null || _saving.contains(id)) return;
    if (notices.any((notice) => notice.id == id && notice.isRead)) return;

    final repository = ref.read(noticeRepositoryProvider);
    final isSaved = await _saveRead({id}, () => repository.markRead(id));
    if (isSaved || !ref.mounted) return;

    ref.read(expandedNoticeProvider.notifier).close(id);
    ref.read(noticeFailureProvider.notifier).report(MarkReadFailure(id));
  }

  Future<void> markAllRead() async {
    final unread = _idsWhere((notice) => !notice.isRead);
    if (unread.isEmpty) return;

    final isSaved = await _saveRead(
      unread,
      ref.read(noticeRepositoryProvider).markAllRead,
    );
    if (!ref.mounted) return;

    if (isSaved) {
      _setRead(_idsWhere((_) => true), isRead: true);
    } else {
      ref
          .read(noticeFailureProvider.notifier)
          .report(const MarkAllReadFailure());
    }
  }

  Future<bool> _saveRead(Set<String> ids, Future<void> Function() save) async {
    _saving.addAll(ids);
    _setRead(ids, isRead: true);
    try {
      await save();

      return true;
    } on AppFailure {
      if (ref.mounted) _setRead(ids, isRead: false);

      return false;
    } finally {
      _saving.removeAll(ids);
    }
  }

  void _setRead(Set<String> ids, {required bool isRead}) {
    final notices = _loaded;
    if (notices == null) return;

    state = AsyncData(_withRead(notices, ids, isRead: isRead));
  }

  Set<String> _idsWhere(bool Function(Notice notice) test) => {
    for (final notice in _loaded ?? const <Notice>[])
      if (test(notice)) notice.id,
  };

  List<Notice> _withRead(
    List<Notice> notices,
    Set<String> ids, {
    required bool isRead,
  }) => [
    for (final notice in notices)
      ids.contains(notice.id) ? notice.copyWith(isRead: isRead) : notice,
  ];
}
