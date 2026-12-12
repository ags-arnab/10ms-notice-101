import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/core/utils/api_formats.dart';
import 'package:notice_101/core/utils/app_durations.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

part 'notice_dto.freezed.dart';
part 'notice_dto.g.dart';

@freezed
abstract class NoticeDto with _$NoticeDto {
  const factory NoticeDto({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? link,
  }) = _NoticeDto;

  const NoticeDto._();

  factory NoticeDto.fromJson(Map<String, dynamic> json) =>
      _$NoticeDtoFromJson(json);

  Notice toEntity(DateTime serverTime) => Notice(
    id: id,
    category: category,
    titleEn: titleEn,
    titleBn: titleBn,
    bodyEn: bodyEn,
    bodyBn: bodyBn,
    publishedAt: _resolvePublishedAt(serverTime),
    isRead: isRead,
    link: link,
  );

  DateTime _resolvePublishedAt(DateTime serverTime) {
    final [hour, minute, second] = publishedAt
        .split(ApiFormats.timeSeparator)
        .map(int.parse)
        .toList();
    final today = DateTime(
      serverTime.year,
      serverTime.month,
      serverTime.day,
      hour,
      minute,
      second,
    );

    return today.isAfter(serverTime) ? today.subtract(AppDurations.day) : today;
  }
}
