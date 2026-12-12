import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_row.dart';

class NoticesSkeleton extends StatelessWidget {
  const NoticesSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: .all(spacing.lg),
      child: Column(
        spacing: spacing.lg,
        children: List.filled(
          context.sizes.skeletonRows,
          const NoticeSkeletonRow(),
        ),
      ),
    );
  }
}
