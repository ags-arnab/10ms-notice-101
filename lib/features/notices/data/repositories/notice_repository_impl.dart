import 'package:dio/dio.dart';
import 'package:notice_101/core/network/dio_exception_mapper.dart';
import 'package:notice_101/features/notices/data/sources/notice_local_source.dart';
import 'package:notice_101/features/notices/data/sources/notice_remote_source.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({required this._remote, required this._local});

  final NoticeRemoteSource _remote;
  final NoticeLocalSource _local;
  final Set<String> _knownIds = {};

  @override
  Future<List<Notice>> getNotices({NoticeFilter filter = .all}) {
    return _guard(() async {
      final response = await _remote.fetchNotices(
        isUnreadOnly: filter == .unread,
      );
      final notices = response.toEntities()
        ..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));
      _knownIds.addAll(notices.map((notice) => notice.id));

      return notices;
    });
  }

  @override
  Future<void> markRead(String id) {
    return _guard(() async {
      await _remote.markRead(id);
      await _local.setRead([id], isRead: true);
    });
  }

  @override
  Future<void> markUnread(String id) {
    return _guard(() async {
      await _remote.markUnread(id);
      await _local.setRead([id], isRead: false);
    });
  }

  @override
  Future<void> markAllRead() {
    return _guard(() async {
      await _remote.markAllRead();
      await _local.setRead(_knownIds, isRead: true);
    });
  }

  Future<T> _guard<T>(Future<T> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      throw error.toFailure();
    }
  }
}
