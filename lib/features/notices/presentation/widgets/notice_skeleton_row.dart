import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/widgets/app_skeleton_box.dart';

class NoticeSkeletonRow extends StatelessWidget {
  const NoticeSkeletonRow({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final sizes = context.sizes;

    return Card(
      child: Padding(
        padding: .all(spacing.md),
        child: Row(
          spacing: spacing.md,
          children: [
            AppSkeletonBox(
              height: sizes.iconTile,
              width: sizes.iconTile,
              radius: context.radius.tile,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: .stretch,
                spacing: spacing.sm,
                children: [
                  FractionallySizedBox(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: sizes.skeletonTitleLine,
                    child: AppSkeletonBox(height: sizes.skeletonLine),
                  ),
                  FractionallySizedBox(
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: sizes.skeletonShortLine,
                    child: AppSkeletonBox(height: sizes.skeletonLineSmall),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
