import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme_extensions.dart';
import 'package:notice_101/core/utils/app_colors.dart';
import 'package:notice_101/core/utils/app_font_weights.dart';
import 'package:notice_101/core/utils/app_opacity.dart';
import 'package:notice_101/core/utils/app_radius.dart';
import 'package:notice_101/core/utils/app_sizes.dart';
import 'package:notice_101/core/utils/app_spacing.dart';

abstract final class AppTheme {
  static final ThemeData light = _build(_lightScheme);
  static final ThemeData dark = _build(_darkScheme);

  static const ColorScheme _lightScheme = ColorScheme(
    brightness: .light,
    primary: AppColors.primary,
    onPrimary: AppColors.white,
    primaryContainer: AppColors.primaryContainer,
    onPrimaryContainer: AppColors.ink,
    secondary: AppColors.primary,
    onSecondary: AppColors.white,
    error: AppColors.error,
    onError: AppColors.white,
    errorContainer: AppColors.lightErrorContainer,
    onErrorContainer: AppColors.error,
    surface: AppColors.white,
    onSurface: AppColors.ink,
    onSurfaceVariant: AppColors.lightMuted,
    surfaceContainerLow: AppColors.white,
    surfaceContainerHighest: AppColors.lightSkeleton,
    outline: AppColors.lightOutline,
    outlineVariant: AppColors.lightOutlineVariant,
    inverseSurface: AppColors.ink,
    onInverseSurface: AppColors.white,
    inversePrimary: AppColors.amber,
  );

  static const ColorScheme _darkScheme = ColorScheme(
    brightness: .dark,
    primary: AppColors.darkPrimary,
    onPrimary: AppColors.ink,
    primaryContainer: AppColors.darkPrimaryContainer,
    onPrimaryContainer: AppColors.darkOnPrimaryContainer,
    secondary: AppColors.darkPrimary,
    onSecondary: AppColors.ink,
    error: AppColors.darkError,
    onError: AppColors.ink,
    errorContainer: AppColors.darkErrorContainer,
    onErrorContainer: AppColors.darkOnErrorContainer,
    surface: AppColors.ink,
    onSurface: AppColors.darkText,
    onSurfaceVariant: AppColors.darkMuted,
    surfaceContainerLow: AppColors.darkCard,
    surfaceContainerHighest: AppColors.darkSkeleton,
    outline: AppColors.darkOutline,
    outlineVariant: AppColors.darkOutlineVariant,
    inverseSurface: AppColors.darkText,
    onInverseSurface: AppColors.ink,
    inversePrimary: AppColors.primary,
  );

  static ThemeData _build(ColorScheme scheme) {
    final base = ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      extensions: const [AppSpacingTheme(), AppRadiusTheme(), AppSizesTheme()],
    );
    final text = _text(base.textTheme);

    return base.copyWith(
      textTheme: text,
      appBarTheme: _appBar(scheme, text),
      cardTheme: _card(scheme),
      chipTheme: _chip(scheme, text),
      snackBarTheme: _snackBar(scheme, text),
      filledButtonTheme: _filledButton(text),
      textButtonTheme: _textButton(scheme, text),
    );
  }

  static TextTheme _text(TextTheme base) {
    return base.copyWith(
      titleLarge: base.titleLarge?.copyWith(fontWeight: AppFontWeights.bold),
      titleMedium: base.titleMedium?.copyWith(fontWeight: AppFontWeights.bold),
      titleSmall: base.titleSmall?.copyWith(fontWeight: AppFontWeights.bold),
      labelMedium: base.labelMedium?.copyWith(fontWeight: AppFontWeights.bold),
      labelSmall: base.labelSmall?.copyWith(fontWeight: AppFontWeights.bold),
    );
  }

  static AppBarThemeData _appBar(ColorScheme scheme, TextTheme text) {
    return AppBarThemeData(
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      elevation: AppSizes.flat,
      scrolledUnderElevation: AppSizes.flat,
      toolbarHeight: AppSizes.toolbarHeight,
      centerTitle: false,
      titleTextStyle: text.titleLarge?.copyWith(color: scheme.onSurface),
    );
  }

  static CardThemeData _card(ColorScheme scheme) {
    return CardThemeData(
      color: scheme.surfaceContainerLow,
      elevation: AppSizes.flat,
      margin: .zero,
      clipBehavior: .antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: BorderSide(color: scheme.outlineVariant, width: AppSizes.border),
      ),
    );
  }

  static ChipThemeData _chip(ColorScheme scheme, TextTheme text) {
    return ChipThemeData(
      showCheckmark: false,
      shape: const StadiumBorder(),
      padding: const .symmetric(horizontal: AppSpacing.xs),
      color: WidgetStateProperty.resolveWith(
        (states) => states.contains(WidgetState.selected)
            ? scheme.primary
            : scheme.surface,
      ),
      side: WidgetStateBorderSide.resolveWith(
        (states) => BorderSide(
          color: states.contains(WidgetState.selected)
              ? scheme.primary
              : scheme.outline,
          width: AppSizes.border,
        ),
      ),
      labelStyle: text.labelLarge?.copyWith(
        color: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? scheme.onPrimary
              : scheme.onSurfaceVariant,
        ),
      ),
    );
  }

  static SnackBarThemeData _snackBar(ColorScheme scheme, TextTheme text) {
    return SnackBarThemeData(
      behavior: .floating,
      elevation: AppSizes.flat,
      backgroundColor: scheme.inverseSurface,
      actionTextColor: scheme.inversePrimary,
      actionOverflowThreshold: AppSizes.snackbarActionOverflow,
      insetPadding: const .all(AppSpacing.lg),
      contentTextStyle: text.bodyMedium?.copyWith(
        color: scheme.onInverseSurface,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.snackbar),
      ),
    );
  }

  static FilledButtonThemeData _filledButton(TextTheme text) {
    return FilledButtonThemeData(
      style: ButtonStyle(
        shape: const WidgetStatePropertyAll(StadiumBorder()),
        minimumSize: const WidgetStatePropertyAll(
          Size(AppSizes.minTapTarget, AppSizes.buttonHeight),
        ),
        padding: const WidgetStatePropertyAll(
          .symmetric(horizontal: AppSpacing.lg),
        ),
        textStyle: WidgetStatePropertyAll(
          text.labelLarge?.copyWith(fontWeight: AppFontWeights.bold),
        ),
      ),
    );
  }

  static TextButtonThemeData _textButton(ColorScheme scheme, TextTheme text) {
    return TextButtonThemeData(
      style: ButtonStyle(
        foregroundColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.disabled)
              ? scheme.onSurface.withValues(alpha: AppOpacity.disabled)
              : scheme.primary,
        ),
        textStyle: WidgetStatePropertyAll(
          text.labelLarge?.copyWith(fontWeight: AppFontWeights.bold),
        ),
      ),
    );
  }
}
