import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/data/dto/notice_dto.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

part 'notices_response_dto.freezed.dart';
part 'notices_response_dto.g.dart';

@freezed
abstract class NoticesResponseDto with _$NoticesResponseDto {
  const factory NoticesResponseDto({
    required DateTime serverTime,
    required List<NoticeDto> notices,
  }) = _NoticesResponseDto;

  const NoticesResponseDto._();

  factory NoticesResponseDto.fromJson(Map<String, dynamic> json) =>
      _$NoticesResponseDtoFromJson(json);

  List<Notice> toEntities() => [
    for (final notice in notices) notice.toEntity(serverTime),
  ];
}
