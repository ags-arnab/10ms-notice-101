import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/core/widgets/app_filter_chip.dart';
import 'package:notice_101/core/widgets/app_filter_chip_skeleton.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/presentation/providers/has_notices_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_filter_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/unread_count_provider.dart';

class NoticeFilterBar extends ConsumerWidget {
  const NoticeFilterBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(
      noticesProvider.select((notices) => notices is AsyncLoading),
    );
    if (!isLoading && !ref.watch(hasNoticesProvider)) {
      return const SizedBox.shrink();
    }

    final selected = ref.watch(noticeFilterProvider);
    final unreadCount = ref.watch(unreadCountProvider);
    final select = ref.read(noticeFilterProvider.notifier).select;
    final spacing = context.spacing;

    return Padding(
      padding: .symmetric(horizontal: spacing.lg, vertical: spacing.sm),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Wrap(
          spacing: spacing.sm,
          children: [
            for (final filter in NoticeFilter.values)
              if (isLoading)
                AppFilterChipSkeleton(
                  label: context.tr(_labelKey(filter)),
                  hasCount: filter == .unread,
                )
              else
                AppFilterChip(
                  label: context.tr(_labelKey(filter)),
                  isSelected: filter == selected,
                  count: filter == .unread ? unreadCount : null,
                  onSelected: () => select(filter),
                ),
          ],
        ),
      ),
    );
  }

  String _labelKey(NoticeFilter filter) => switch (filter) {
    .all => AppStrings.filterAll,
    .unread => AppStrings.filterUnread,
    .exams => AppStrings.filterExams,
    .classes => AppStrings.filterClasses,
    .general => AppStrings.filterGeneral,
  };
}
