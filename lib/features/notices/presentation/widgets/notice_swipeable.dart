import 'package:material_ui/material_ui.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_swipe_background.dart';

class NoticeSwipeable extends StatelessWidget {
  const NoticeSwipeable({
    super.key,
    required this.notice,
    required this.onSwipe,
    required this.child,
  });

  final Notice notice;
  final VoidCallback onSwipe;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(notice.id),
      direction: .startToEnd,
      confirmDismiss: (_) async {
        onSwipe();

        return false;
      },
      background: NoticeSwipeBackground(isRead: notice.isRead),
      child: child,
    );
  }
}
