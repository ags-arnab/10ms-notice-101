import 'package:dio/dio.dart';
import 'package:notice_101/core/utils/api_endpoints.dart';
import 'package:notice_101/features/notices/data/dto/notices_response_dto.dart';

class NoticeRemoteSource {
  NoticeRemoteSource({required this._dio});

  final Dio _dio;

  Future<NoticesResponseDto> fetchNotices({required bool isUnreadOnly}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.notices,
      queryParameters: {
        if (isUnreadOnly) ApiEndpoints.filterParam: ApiEndpoints.filterUnread,
      },
    );

    return NoticesResponseDto.fromJson(response.data!);
  }

  Future<void> markRead(String id) =>
      _dio.post<void>(ApiEndpoints.markRead(id));

  Future<void> markUnread(String id) =>
      _dio.post<void>(ApiEndpoints.markUnread(id));

  Future<void> markAllRead() => _dio.post<void>(ApiEndpoints.readAll);
}
