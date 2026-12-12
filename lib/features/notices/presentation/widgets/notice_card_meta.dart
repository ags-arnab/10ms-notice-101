import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_durations.dart';
import 'package:notice_101/core/utils/app_formatters.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

class NoticeCardMeta extends StatelessWidget {
  const NoticeCardMeta({super.key, required this.notice});

  final Notice notice;

  @override
  Widget build(BuildContext context) {
    return Text(
      context.tr(
        AppStrings.noticeMeta,
        args: [_timeLabel(context), context.tr(_categoryKey)],
      ),
      style: context.text.bodySmall?.copyWith(
        color: context.colors.onSurfaceVariant,
      ),
    );
  }

  String get _categoryKey => switch (notice.category) {
    .general => AppStrings.filterGeneral,
    .classes => AppStrings.filterClasses,
    .exams => AppStrings.filterExams,
  };

  String _timeLabel(BuildContext context) {
    final now = DateTime.now();
    final age = now.difference(notice.publishedAt);

    if (!DateUtils.isSameDay(now, notice.publishedAt)) {
      return context.tr(AppStrings.timeYesterday);
    }
    if (age >= AppDurations.hour) {
      return context.tr(
        AppStrings.timeHoursAgo,
        args: [AppFormatters.number(context, age.inHours)],
      );
    }
    if (age >= AppDurations.minute) {
      return context.tr(
        AppStrings.timeMinutesAgo,
        args: [AppFormatters.number(context, age.inMinutes)],
      );
    }

    return context.tr(AppStrings.timeJustNow);
  }
}
