import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_swipeable.dart';

class NoticeList extends StatelessWidget {
  const NoticeList({
    super.key,
    required this.notices,
    required this.expandedId,
    required this.onOpen,
    required this.onSwipe,
    required this.onRefresh,
  });

  final List<Notice> notices;
  final String? expandedId;
  final ValueChanged<Notice> onOpen;
  final ValueChanged<Notice> onSwipe;
  final RefreshCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: .symmetric(horizontal: spacing.lg, vertical: spacing.sm),
        itemCount: notices.length,
        separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
        itemBuilder: (_, index) {
          final notice = notices[index];

          return NoticeSwipeable(
            key: ValueKey(notice.id),
            notice: notice,
            onSwipe: () => onSwipe(notice),
            child: NoticeCard(
              notice: notice,
              isExpanded: notice.id == expandedId,
              onTap: () => onOpen(notice),
            ),
          );
        },
      ),
    );
  }
}
