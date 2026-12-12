import 'package:json_annotation/json_annotation.dart';
import 'package:notice_101/features/notices/data/dto/notice_dto.dart';

part 'mock_notice_payloads.g.dart';

@JsonSerializable(createToJson: false)
class MockNoticeSeed {
  const MockNoticeSeed({required this.notices});

  factory MockNoticeSeed.fromJson(Map<String, dynamic> json) =>
      _$MockNoticeSeedFromJson(json);

  final List<NoticeDto> notices;
}

@JsonSerializable(createFactory: false)
class MarkReadResponse {
  const MarkReadResponse({required this.id, required this.isRead});

  final String id;
  final bool isRead;

  Map<String, dynamic> toJson() => _$MarkReadResponseToJson(this);
}

@JsonSerializable(createFactory: false)
class MarkAllReadResponse {
  const MarkAllReadResponse({required this.updated});

  final int updated;

  Map<String, dynamic> toJson() => _$MarkAllReadResponseToJson(this);
}
