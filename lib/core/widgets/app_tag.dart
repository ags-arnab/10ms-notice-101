import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';

class AppTag extends StatelessWidget {
  const AppTag({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spacing = context.spacing;

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: colors.primaryContainer,
        shape: const StadiumBorder(),
      ),
      child: Padding(
        padding: .symmetric(horizontal: spacing.md, vertical: spacing.xs),
        child: Row(
          mainAxisSize: .min,
          spacing: spacing.xs,
          children: [
            Icon(
              icon,
              size: context.sizes.tagIcon,
              color: colors.onPrimaryContainer,
            ),
            Flexible(
              child: Text(
                label,
                style: context.text.labelMedium?.copyWith(
                  color: colors.onPrimaryContainer,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
