import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/widgets/app_tone.dart';

class AppIconTile extends StatelessWidget {
  const AppIconTile({
    super.key,
    required this.icon,
    this.tone = .primary,
    this.isCircle = false,
  });

  final IconData icon;
  final AppTone tone;
  final bool isCircle;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final sizes = context.sizes;
    final (background, foreground) = switch (tone) {
      .primary => (colors.primaryContainer, colors.onPrimaryContainer),
      .error => (colors.errorContainer, colors.onErrorContainer),
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        shape: isCircle ? .circle : .rectangle,
        borderRadius: isCircle
            ? null
            : BorderRadius.circular(context.radius.tile),
      ),
      child: SizedBox.square(
        dimension: isCircle ? sizes.stateIcon : sizes.iconTile,
        child: Icon(
          icon,
          color: foreground,
          size: isCircle ? sizes.stateIconGlyph : sizes.iconTileGlyph,
        ),
      ),
    );
  }
}
