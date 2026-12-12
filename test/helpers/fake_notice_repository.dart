import 'dart:async';

import 'package:notice_101/core/error/app_failure.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

class FakeNoticeRepository implements NoticeRepository {
  FakeNoticeRepository({required this.notices});

  List<Notice> notices;
  bool shouldFail = false;
  Completer<void>? saveGate;
  int fetchCount = 0;
  int markReadCount = 0;
  int markUnreadCount = 0;
  int markAllReadCount = 0;

  @override
  Future<List<Notice>> getNotices({NoticeFilter filter = .all}) async {
    fetchCount++;
    _throwIfFailing();

    return [
      for (final notice in notices)
        if (filter != .unread || !notice.isRead) notice,
    ];
  }

  @override
  Future<void> markRead(String id) async {
    markReadCount++;
    _throwIfFailing();
    await saveGate?.future;
    _setRead(id, isRead: true);
  }

  @override
  Future<void> markUnread(String id) async {
    markUnreadCount++;
    _throwIfFailing();
    await saveGate?.future;
    _setRead(id, isRead: false);
  }

  @override
  Future<void> markAllRead() async {
    markAllReadCount++;
    _throwIfFailing();
    await saveGate?.future;
    notices = [for (final notice in notices) notice.copyWith(isRead: true)];
  }

  void _setRead(String id, {required bool isRead}) {
    notices = [
      for (final notice in notices)
        notice.id == id ? notice.copyWith(isRead: isRead) : notice,
    ];
  }

  void _throwIfFailing() {
    if (shouldFail) throw const ServerFailure();
  }
}
