import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_durations.dart';
import 'package:notice_101/core/utils/app_opacity.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card_header.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({super.key, required this.notice});

  final Notice notice;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: notice.isRead ? AppOpacity.read : AppOpacity.full,
      duration: AppDurations.fade,
      child: Card(
        shape: notice.isRead
            ? null
            : RoundedRectangleBorder(
                borderRadius: .circular(context.radius.card),
                side: BorderSide(
                  color: context.colors.outline,
                  width: context.sizes.borderStrong,
                ),
              ),
        child: Padding(
          padding: .all(context.spacing.md),
          child: NoticeCardHeader(notice: notice),
        ),
      ),
    );
  }
}
