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
    ref.listen(noticeFailureProvider, (_, id) {
      if (id == null) return;

      showAppSnackbar(
        context,
        message: context.tr(AppStrings.markReadFailed),
        actionLabel: context.tr(AppStrings.retry),
        onAction: () => ref.read(noticesProvider.notifier).reopen(id),
      );
      ref.read(noticeFailureProvider.notifier).clear();
    });

    return child;
  }
}
