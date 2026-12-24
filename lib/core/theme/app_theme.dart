import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_sizes.dart';

abstract final class AppTheme {
  static final ThemeData light = _buildTheme(
    brightness: Brightness.light,
    posColors: PosColors.light,
    colorScheme: const ColorScheme.light(
      primary: AppPalette.primaryAccent,
      onPrimary: AppPalette.white,
      primaryContainer: AppPalette.toolbarBackground,
      onPrimaryContainer: AppPalette.cardContent,
      secondary: AppPalette.primaryHeader,
      onSecondary: AppPalette.white,
      surface: AppPalette.formBackground,
      onSurface: AppPalette.cardContent,
      surfaceContainerHighest: AppPalette.actionCardBackground,
      outline: AppPalette.actionCardBorder,
    ),
  );

  static final ThemeData dark = _buildTheme(
    brightness: Brightness.dark,
    posColors: PosColors.dark,
    colorScheme: const ColorScheme.dark(
      primary: AppPalette.darkAccent,
      onPrimary: AppPalette.darkPageBackground,
      primaryContainer: AppPalette.darkToolbarBackground,
      onPrimaryContainer: AppPalette.darkCardContent,
      secondary: AppPalette.primaryHeader,
      onSecondary: AppPalette.white,
      surface: AppPalette.darkSurface,
      onSurface: AppPalette.darkCardContent,
      surfaceContainerHighest: AppPalette.darkActionCardBackground,
      outline: AppPalette.darkActionCardBorder,
    ),
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required PosColors posColors,
    required ColorScheme colorScheme,
  }) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: posColors.pageBackground,
    );

    final textTheme = base.textTheme.copyWith(
      // Top menu bar label style
      titleSmall: base.textTheme.titleSmall?.copyWith(
        fontSize: AppSizes.topMenuFontSize,
        fontWeight: FontWeight.w600,
        height: 1.2,
      ),
      // Brand card title
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontSize: AppSizes.brandTitleFontSize,
        fontWeight: FontWeight.w700,
        height: 1.15,
      ),
      // Brand card subtitle
      bodySmall: base.textTheme.bodySmall?.copyWith(
        fontSize: AppSizes.brandSubtitleFontSize,
        fontWeight: FontWeight.w400,
        height: 1.2,
      ),
      // Action card label
      labelLarge: base.textTheme.labelLarge?.copyWith(
        fontSize: AppSizes.actionCardLabelFontSize,
        fontWeight: FontWeight.w700,
        height: AppSizes.actionCardLabelLineHeight,
        letterSpacing: -0.1,
      ),
    );

    return base.copyWith(
      textTheme: textTheme,
      extensions: [posColors],
      appBarTheme: AppBarTheme(
        backgroundColor: posColors.headerBackground,
        foregroundColor: posColors.onHeader,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: posColors.onHeader,
        ),
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: colorScheme.surface,
        surfaceTintColor: Colors.transparent,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: posColors.headerBackground,
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: posColors.onHeader,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusSm),
        ),
      ),
      tooltipTheme: TooltipThemeData(
        waitDuration: const Duration(milliseconds: 450),
        textStyle: textTheme.bodySmall?.copyWith(color: posColors.onHeader),
        decoration: BoxDecoration(
          color: posColors.headerBackground,
          borderRadius: BorderRadius.circular(AppSizes.radiusSm),
        ),
      ),
    );
  }
}
