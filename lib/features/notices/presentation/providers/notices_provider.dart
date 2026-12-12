import 'dart:async';

import 'package:notice_101/core/error/app_failure.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/expanded_notice_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_failure_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_undo_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_provider.g.dart';

@riverpod
class NoticesNotifier extends _$NoticesNotifier {
  final _saving = <String, bool>{};
  final _readWhenSaved = <String>{};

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
      (notices) => [
        for (final notice in notices)
          notice.copyWith(isRead: _saving[notice.id] ?? notice.isRead),
      ],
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

  void swipe(Notice notice) {
    unawaited(setRead(notice.id, isRead: !notice.isRead));
  }

  Future<void> markRead(String id) async {
    if (_saving[id] == false) _readWhenSaved.add(id);
    if (!_canSave(id, isRead: true)) return;

    final isSaved = await _saveOne(id, isRead: true);
    if (isSaved || !ref.mounted) return;

    ref.read(noticeFailureProvider.notifier).report(MarkReadFailure(id));
  }

  Future<void> setRead(
    String id, {
    required bool isRead,
    bool offersUndo = true,
  }) async {
    if (!_canSave(id, isRead: isRead)) return;

    if (!isRead) ref.read(expandedNoticeProvider.notifier).close(id);
    final isSaved = await _saveOne(id, isRead: isRead);
    if (!ref.mounted) return;

    final wasOpened = _readWhenSaved.remove(id);
    if (!isSaved) {
      ref
          .read(noticeFailureProvider.notifier)
          .report(SetReadFailure(id, isRead: isRead));
    } else if (wasOpened) {
      unawaited(markRead(id));
    } else if (offersUndo) {
      ref
          .read(noticeUndoProvider.notifier)
          .offer(NoticeReadChange(id, isRead: isRead));
    }
  }

  Future<void> markAllRead() async {
    final unread = _idsWhere(
      (notice) => !notice.isRead && !_saving.containsKey(notice.id),
    );
    if (unread.isEmpty) return;

    final isSaved = await _save(
      unread,
      isRead: true,
      save: ref.read(noticeRepositoryProvider).markAllRead,
    );
    if (!ref.mounted) return;

    if (isSaved) {
      _setRead(
        _idsWhere((notice) => _saving[notice.id] != false),
        isRead: true,
      );
    } else {
      ref
          .read(noticeFailureProvider.notifier)
          .report(const MarkAllReadFailure());
    }
  }

  bool _canSave(String id, {required bool isRead}) {
    final notices = _loaded;
    if (notices == null || _saving.containsKey(id)) return false;

    return notices.any((notice) => notice.id == id && notice.isRead != isRead);
  }

  Future<bool> _saveOne(String id, {required bool isRead}) {
    final repository = ref.read(noticeRepositoryProvider);

    return _save(
      {id},
      isRead: isRead,
      save: () => isRead ? repository.markRead(id) : repository.markUnread(id),
    );
  }

  Future<bool> _save(
    Set<String> ids, {
    required bool isRead,
    required Future<void> Function() save,
  }) async {
    for (final id in ids) {
      _saving[id] = isRead;
    }
    _setRead(ids, isRead: isRead);
    try {
      await save();

      return true;
    } on AppFailure {
      if (ref.mounted) _rollBack(ids, isRead: isRead);

      return false;
    } finally {
      ids.forEach(_saving.remove);
    }
  }

  void _rollBack(Set<String> ids, {required bool isRead}) {
    _setRead(ids, isRead: !isRead);
    if (isRead) ids.forEach(ref.read(expandedNoticeProvider.notifier).close);
  }

  void _setRead(Set<String> ids, {required bool isRead}) {
    final notices = _loaded;
    if (notices == null) return;

    state = AsyncData([
      for (final notice in notices)
        ids.contains(notice.id) ? notice.copyWith(isRead: isRead) : notice,
    ]);
  }

  Set<String> _idsWhere(bool Function(Notice notice) test) => {
    for (final notice in _loaded ?? const <Notice>[])
      if (test(notice)) notice.id,
  };
}
