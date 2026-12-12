import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';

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
    final locale = Localizations.localeOf(context).toLanguageTag();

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
                NumberFormat.decimalPattern(locale).format(count),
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
