import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_repository.g.dart';

abstract interface class NoticeRepository {
  Future<List<Notice>> getNotices({NoticeFilter filter = .all});

  Future<void> markRead(String id);

  Future<void> markUnread(String id);

  Future<void> markAllRead();
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) => throw UnimplementedError();
