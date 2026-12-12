import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/core/widgets/app_filter_chip.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return Padding(
      padding: .symmetric(horizontal: spacing.lg, vertical: spacing.sm),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Wrap(
          spacing: spacing.sm,
          children: [
            AppFilterChip(
              label: context.tr(AppStrings.filterAll),
              isSelected: true,
              onSelected: () {},
            ),
            AppFilterChip(
              label: context.tr(AppStrings.filterUnread),
              isSelected: false,
              onSelected: () {},
            ),
          ],
        ),
      ),
    );
  }
}
