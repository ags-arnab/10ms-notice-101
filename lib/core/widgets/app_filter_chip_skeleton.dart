import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/widgets/app_skeleton_box.dart';

class AppFilterChipSkeleton extends StatelessWidget {
  const AppFilterChipSkeleton({
    super.key,
    required this.label,
    this.hasCount = false,
  });

  final String label;
  final bool hasCount;

  @override
  Widget build(BuildContext context) {
    final sizes = context.sizes;

    return ExcludeSemantics(
      child: IgnorePointer(
        child: ChoiceChip(
          selected: false,
          onSelected: (_) {},
          side: BorderSide(
            color: context.colors.outlineVariant,
            width: sizes.border,
          ),
          label: Row(
            mainAxisSize: .min,
            spacing: context.spacing.xs,
            children: [
              Stack(
                children: [
                  Visibility.maintain(visible: false, child: Text(label)),
                  Positioned.fill(
                    child: Column(
                      mainAxisAlignment: .center,
                      crossAxisAlignment: .stretch,
                      children: [
                        AppSkeletonBox(height: sizes.skeletonLineSmall),
                      ],
                    ),
                  ),
                ],
              ),
              if (hasCount)
                AppSkeletonBox(
                  height: sizes.countBadge,
                  width: sizes.countBadge,
                  radius: sizes.countBadge,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
