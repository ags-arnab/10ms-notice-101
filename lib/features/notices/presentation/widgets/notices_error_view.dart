import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/utils/app_icons.dart';
import 'package:notice_101/core/utils/app_strings.dart';
import 'package:notice_101/core/widgets/app_state_view.dart';

class NoticesErrorView extends StatelessWidget {
  const NoticesErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return AppStateView(
      icon: AppIcons.loadFailed,
      tone: .error,
      title: context.tr(AppStrings.loadFailedTitle),
      message: context.tr(AppStrings.loadFailedMessage),
      actionLabel: context.tr(AppStrings.retry),
      onAction: onRetry,
    );
  }
}
