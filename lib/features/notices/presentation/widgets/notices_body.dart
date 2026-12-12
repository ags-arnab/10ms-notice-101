import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/notices/presentation/providers/expanded_notice_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/filtered_notices_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/has_notices_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_filter_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_provider.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_list.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_caught_up_view.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_empty_view.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_error_view.dart';
import 'package:notice_101/features/notices/presentation/widgets/notices_skeleton.dart';

class NoticesBody extends ConsumerWidget {
  const NoticesBody({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notices = ref.watch(filteredNoticesProvider);
    final hasNotices = ref.watch(hasNoticesProvider);
    final isUnreadFilter = ref.watch(noticeFilterProvider) == .unread;
    final expandedId = ref.watch(expandedNoticeProvider);
    final notifier = ref.read(noticesProvider.notifier);

    return switch (notices) {
      AsyncError() => NoticesErrorView(onRetry: notifier.retry),
      AsyncData(:final value) when value.isNotEmpty => NoticeList(
        notices: value,
        expandedId: expandedId,
        onOpen: notifier.toggle,
        onSwipe: notifier.swipe,
        onRefresh: notifier.refresh,
      ),
      AsyncData() when hasNotices && isUnreadFilter => NoticesCaughtUpView(
        onRefresh: notifier.refresh,
      ),
      AsyncData() => NoticesEmptyView(onRefresh: notifier.refresh),
      AsyncLoading() => const NoticesSkeleton(),
    };
  }
}
