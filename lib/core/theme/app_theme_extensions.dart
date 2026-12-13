import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/utils/app_radius.dart';
import 'package:notice_101/core/utils/app_sizes.dart';
import 'package:notice_101/core/utils/app_spacing.dart';

@immutable
class AppSpacingTheme extends ThemeExtension<AppSpacingTheme> {
  const AppSpacingTheme({
    this.xs = AppSpacing.xs,
    this.sm = AppSpacing.sm,
    this.md = AppSpacing.md,
    this.lg = AppSpacing.lg,
    this.xl = AppSpacing.xl,
    this.xxl = AppSpacing.xxl,
  });

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;

  @override
  AppSpacingTheme copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
  }) {
    return AppSpacingTheme(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
    );
  }

  @override
  AppSpacingTheme lerp(AppSpacingTheme? other, double t) => other ?? this;
}

@immutable
class AppRadiusTheme extends ThemeExtension<AppRadiusTheme> {
  const AppRadiusTheme({
    this.card = AppRadius.card,
    this.tile = AppRadius.tile,
    this.snackbar = AppRadius.snackbar,
    this.skeleton = AppRadius.skeleton,
  });

  final double card;
  final double tile;
  final double snackbar;
  final double skeleton;

  @override
  AppRadiusTheme copyWith({
    double? card,
    double? tile,
    double? snackbar,
    double? skeleton,
  }) {
    return AppRadiusTheme(
      card: card ?? this.card,
      tile: tile ?? this.tile,
      snackbar: snackbar ?? this.snackbar,
      skeleton: skeleton ?? this.skeleton,
    );
  }

  @override
  AppRadiusTheme lerp(AppRadiusTheme? other, double t) => other ?? this;
}

@immutable
class AppSizesTheme extends ThemeExtension<AppSizesTheme> {
  const AppSizesTheme({
    this.iconTile = AppSizes.iconTile,
    this.iconTileGlyph = AppSizes.iconTileGlyph,
    this.stateIcon = AppSizes.stateIcon,
    this.stateIconGlyph = AppSizes.stateIconGlyph,
    this.minTapTarget = AppSizes.minTapTarget,
    this.countBadge = AppSizes.countBadge,
    this.skeletonLine = AppSizes.skeletonLine,
    this.skeletonLineSmall = AppSizes.skeletonLineSmall,
    this.skeletonTitleLine = AppSizes.skeletonTitleLine,
    this.skeletonShortLine = AppSizes.skeletonShortLine,
    this.skeletonRows = AppSizes.skeletonRows,
    this.border = AppSizes.border,
    this.borderStrong = AppSizes.borderStrong,
    this.toolbarMaxTextScale = AppSizes.toolbarMaxTextScale,
    this.maxTextScale = AppSizes.maxTextScale,
    this.tagIcon = AppSizes.tagIcon,
    this.stateViewWidth = AppSizes.stateViewWidth,
  });

  final double iconTile;
  final double iconTileGlyph;
  final double stateIcon;
  final double stateIconGlyph;
  final double minTapTarget;
  final double countBadge;
  final double skeletonLine;
  final double skeletonLineSmall;
  final double skeletonTitleLine;
  final double skeletonShortLine;
  final int skeletonRows;
  final double border;
  final double borderStrong;
  final double toolbarMaxTextScale;
  final double maxTextScale;
  final double tagIcon;
  final double stateViewWidth;

  @override
  AppSizesTheme copyWith({
    double? iconTile,
    double? iconTileGlyph,
    double? stateIcon,
    double? stateIconGlyph,
    double? minTapTarget,
    double? countBadge,
    double? skeletonLine,
    double? skeletonLineSmall,
    double? skeletonTitleLine,
    double? skeletonShortLine,
    int? skeletonRows,
    double? border,
    double? borderStrong,
    double? toolbarMaxTextScale,
    double? maxTextScale,
    double? tagIcon,
    double? stateViewWidth,
  }) {
    return AppSizesTheme(
      iconTile: iconTile ?? this.iconTile,
      iconTileGlyph: iconTileGlyph ?? this.iconTileGlyph,
      stateIcon: stateIcon ?? this.stateIcon,
      stateIconGlyph: stateIconGlyph ?? this.stateIconGlyph,
      minTapTarget: minTapTarget ?? this.minTapTarget,
      countBadge: countBadge ?? this.countBadge,
      skeletonLine: skeletonLine ?? this.skeletonLine,
      skeletonLineSmall: skeletonLineSmall ?? this.skeletonLineSmall,
      skeletonTitleLine: skeletonTitleLine ?? this.skeletonTitleLine,
      skeletonShortLine: skeletonShortLine ?? this.skeletonShortLine,
      skeletonRows: skeletonRows ?? this.skeletonRows,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      toolbarMaxTextScale: toolbarMaxTextScale ?? this.toolbarMaxTextScale,
      maxTextScale: maxTextScale ?? this.maxTextScale,
      tagIcon: tagIcon ?? this.tagIcon,
      stateViewWidth: stateViewWidth ?? this.stateViewWidth,
    );
  }

  @override
  AppSizesTheme lerp(AppSizesTheme? other, double t) => other ?? this;
}

extension AppThemeX on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  AppSpacingTheme get spacing => Theme.of(this).extension<AppSpacingTheme>()!;
  AppRadiusTheme get radius => Theme.of(this).extension<AppRadiusTheme>()!;
  AppSizesTheme get sizes => Theme.of(this).extension<AppSizesTheme>()!;
}
