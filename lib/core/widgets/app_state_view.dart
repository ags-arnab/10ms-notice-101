import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/widgets/app_icon_tile.dart';
import 'package:notice_101/core/widgets/app_tone.dart';

class AppStateView extends StatelessWidget {
  const AppStateView({
    super.key,
    required this.icon,
    required this.title,
    this.tone = .primary,
    this.message,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final AppTone tone;
  final String? message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final text = context.text;

    return Center(
      child: SingleChildScrollView(
        padding: .all(spacing.xl),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: context.sizes.stateViewWidth),
          child: Column(
            mainAxisSize: .min,
            spacing: spacing.sm,
            children: [
              AppIconTile(icon: icon, tone: tone, isCircle: true),
              Text(title, textAlign: .center, style: text.titleMedium),
              if (message case final message?)
                Text(
                  message,
                  textAlign: .center,
                  style: text.bodyMedium?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              if (actionLabel case final actionLabel?)
                FilledButton(onPressed: onAction, child: Text(actionLabel)),
            ],
          ),
        ),
      ),
    );
  }
}
