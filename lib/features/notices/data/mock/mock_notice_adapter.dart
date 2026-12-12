import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:notice_101/core/utils/api_endpoints.dart';
import 'package:notice_101/core/utils/app_durations.dart';
import 'package:notice_101/features/notices/data/dto/notice_dto.dart';
import 'package:notice_101/features/notices/data/dto/notices_response_dto.dart';
import 'package:notice_101/features/notices/data/mock/mock_notice_payloads.dart';

class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter({
    required this._loadSeed,
    required this._savedReadFlags,
    required this._isOffline,
    required this._shouldFail,
    this._delay = AppDurations.mockDelay,
    this._now = DateTime.now,
  });

  final Future<String> Function() _loadSeed;
  final Map<String, bool> Function() _savedReadFlags;
  final Future<bool> Function() _isOffline;
  final bool Function() _shouldFail;
  final Duration _delay;
  final DateTime Function() _now;

  late final Future<Map<String, NoticeDto>> _store = _loadStore();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (await _isOffline()) {
      throw DioException(requestOptions: options, type: .connectionError);
    }

    final shouldFail = _shouldFail();
    await Future<void>.delayed(_delay);
    if (shouldFail) return _error(HttpStatus.internalServerError);

    final store = await _store;
    final path = options.uri.path;
    if (path == ApiEndpoints.notices) return _getNotices(store, options.uri);
    if (path == ApiEndpoints.readAll) return _markAllRead(store);

    for (final notice in store.values) {
      if (path == ApiEndpoints.markRead(notice.id)) {
        return _setRead(store, notice, isRead: true);
      }
      if (path == ApiEndpoints.markUnread(notice.id)) {
        return _setRead(store, notice, isRead: false);
      }
    }

    return _error(HttpStatus.notFound);
  }

  @override
  void close({bool force = false}) {}

  Future<Map<String, NoticeDto>> _loadStore() async {
    final seed = MockNoticeSeed.fromJson(
      jsonDecode(await _loadSeed()) as Map<String, dynamic>,
    );
    final savedReadFlags = _savedReadFlags();

    return {
      for (final notice in seed.notices)
        notice.id: notice.copyWith(
          isRead: savedReadFlags[notice.id] ?? notice.isRead,
        ),
    };
  }

  ResponseBody _getNotices(Map<String, NoticeDto> store, Uri uri) {
    var notices = <NoticeDto>[];
    notices = store.values.toList();

    final isUnreadOnly =
        uri.queryParameters[ApiEndpoints.filterParam] ==
        ApiEndpoints.filterUnread;

    return _json(
      NoticesResponseDto(
        serverTime: _now(),
        notices: [
          for (final notice in notices)
            if (!isUnreadOnly || !notice.isRead) notice,
        ],
      ),
    );
  }

  ResponseBody _setRead(
    Map<String, NoticeDto> store,
    NoticeDto notice, {
    required bool isRead,
  }) {
    store[notice.id] = notice.copyWith(isRead: isRead);

    return _json(MarkReadResponse(id: notice.id, isRead: isRead));
  }

  ResponseBody _markAllRead(Map<String, NoticeDto> store) {
    final updated = store.values.where((notice) => !notice.isRead).length;
    store.updateAll((_, notice) => notice.copyWith(isRead: true));

    return _json(MarkAllReadResponse(updated: updated));
  }

  ResponseBody _json(Object body) => ResponseBody.fromString(
    jsonEncode(body),
    HttpStatus.ok,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  ResponseBody _error(int statusCode) =>
      ResponseBody(const Stream.empty(), statusCode);
}
