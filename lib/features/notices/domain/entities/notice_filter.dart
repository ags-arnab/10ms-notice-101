import 'package:notice_101/features/notices/domain/entities/notice_category.dart';

enum NoticeFilter {
  all,
  unread,
  exams(.exams),
  classes(.classes),
  general(.general);

  const NoticeFilter([this.category]);

  final NoticeCategory? category;
}
