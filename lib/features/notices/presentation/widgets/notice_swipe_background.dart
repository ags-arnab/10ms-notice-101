import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_icons.dart';
import 'package:notice_101/core/utils/app_strings.dart';

class NoticeSwipeBackground extends StatelessWidget {
  const NoticeSwipeBackground({super.key, required this.isRead});

  final bool isRead;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: colors.primaryContainer,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(context.radius.card),
        ),
      ),
      child: Padding(
        padding: .symmetric(horizontal: spacing.lg),
        child: Row(
          spacing: spacing.sm,
          children: [
            Icon(
              isRead ? AppIcons.markUnread : AppIcons.markRead,
              size: context.sizes.iconTileGlyph,
              color: colors.onPrimaryContainer,
            ),
            Flexible(
              child: Text(
                context.tr(
                  isRead
                      ? AppStrings.swipeMarkUnread
                      : AppStrings.swipeMarkRead,
                ),
                style: context.text.labelLarge?.copyWith(
                  color: colors.onPrimaryContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
