import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/core/widgets/app_snackbar.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_undo_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_provider.dart';

class NoticeUndoListener extends ConsumerWidget {
  const NoticeUndoListener({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(noticeUndoProvider, (_, change) {
      if (change == null) return;

      final notifier = ref.read(noticesProvider.notifier);
      showAppSnackbar(
        context,
        message: context.tr(
          change.isRead ? AppStrings.markedRead : AppStrings.markedUnread,
        ),
        actionLabel: context.tr(AppStrings.undo),
        onAction: () => notifier.setRead(
          change.id,
          isRead: !change.isRead,
          offersUndo: false,
        ),
      );
      ref.read(noticeUndoProvider.notifier).clear();
    });

    return child;
  }
}
