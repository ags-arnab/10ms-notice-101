import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_row.dart';

class NoticesSkeleton extends StatelessWidget {
  const NoticesSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return Semantics(
      label: context.tr(AppStrings.loading),
      liveRegion: true,
      child: ExcludeSemantics(
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          padding: .symmetric(horizontal: spacing.lg, vertical: spacing.sm),
          child: Column(
            spacing: spacing.sm,
            children: List.filled(
              context.sizes.skeletonRows,
              const NoticeSkeletonRow(),
            ),
          ),
        ),
      ),
    );
  }
}
