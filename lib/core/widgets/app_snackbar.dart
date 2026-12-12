import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/utils/app_durations.dart';

void showAppSnackbar(
  BuildContext context, {
  required String message,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final action = actionLabel != null && onAction != null
      ? SnackBarAction(label: actionLabel, onPressed: onAction)
      : null;

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        duration: AppDurations.snackbar,
        persist: action != null && MediaQuery.accessibleNavigationOf(context),
        action: action,
      ),
    );
}
