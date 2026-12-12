import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_durations.dart';
import 'package:notice_101/core/utils/app_opacity.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card_body.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card_header.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
  });

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isFaded = notice.isRead && !isExpanded;

    return AnimatedOpacity(
      opacity: isFaded ? AppOpacity.read : AppOpacity.full,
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
        child: Semantics(
          button: true,
          expanded: isExpanded,
          label: notice.isRead ? null : context.tr(AppStrings.filterUnread),
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: .all(context.spacing.md),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  NoticeCardHeader(notice: notice, isEmphasized: !isFaded),
                  AnimatedSize(
                    duration: AppDurations.expand,
                    alignment: .topCenter,
                    child: isExpanded
                        ? NoticeCardBody(notice: notice)
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
