import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/core/widgets/app_snackbar.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_failure_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_provider.dart';

class NoticeFailureListener extends ConsumerWidget {
  const NoticeFailureListener({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(noticeFailureProvider, (_, failure) {
      if (failure == null) return;

      final notifier = ref.read(noticesProvider.notifier);
      final (String message, VoidCallback onRetry) = switch (failure) {
        MarkReadFailure(:final id) => (
          AppStrings.markReadFailed,
          () => notifier.reopen(id),
        ),
        SetReadFailure(:final id, :final isRead) => (
          isRead ? AppStrings.markReadFailed : AppStrings.markUnreadFailed,
          () => notifier.setRead(id, isRead: isRead),
        ),
        MarkAllReadFailure() => (
          AppStrings.markAllReadFailed,
          notifier.markAllRead,
        ),
      };
      showAppSnackbar(
        context,
        message: context.tr(message),
        actionLabel: context.tr(AppStrings.retry),
        onAction: onRetry,
      );
      ref.read(noticeFailureProvider.notifier).clear();
    });

    return child;
  }
}
