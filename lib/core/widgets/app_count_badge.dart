import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_formatters.dart';

class AppCountBadge extends StatelessWidget {
  const AppCountBadge({
    super.key,
    required this.count,
    this.isInverted = false,
  });

  final int count;
  final bool isInverted;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final size = context.sizes.countBadge;

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: isInverted ? colors.onPrimary : colors.primary,
        shape: const StadiumBorder(),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: size, minHeight: size),
        child: Padding(
          padding: .symmetric(horizontal: context.spacing.xs),
          child: Column(
            mainAxisSize: .min,
            mainAxisAlignment: .center,
            children: [
              Text(
                AppFormatters.number(context, count),
                style: context.text.labelSmall?.copyWith(
                  color: isInverted ? colors.primary : colors.onPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
