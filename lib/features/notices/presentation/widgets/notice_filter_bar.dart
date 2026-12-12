import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/core/widgets/app_filter_chip.dart';
import 'package:notice_101/features/notices/presentation/providers/has_notices_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_filter_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/unread_count_provider.dart';

class NoticeFilterBar extends ConsumerWidget {
  const NoticeFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(hasNoticesProvider)) return const SizedBox.shrink();

    final filter = ref.watch(noticeFilterProvider);
    final select = ref.read(noticeFilterProvider.notifier).select;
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
              isSelected: filter == .all,
              onSelected: () => select(.all),
            ),
            AppFilterChip(
              label: context.tr(AppStrings.filterUnread),
              isSelected: filter == .unread,
              count: ref.watch(unreadCountProvider),
              onSelected: () => select(.unread),
            ),
          ],
        ),
      ),
    );
  }
}
