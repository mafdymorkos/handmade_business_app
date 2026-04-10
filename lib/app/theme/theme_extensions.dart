import 'package:flutter/material.dart';

import 'app_colors.dart';

extension AppThemeX on BuildContext {
  ThemeData get appTheme => Theme.of(this);
  ColorScheme get appColors => Theme.of(this).colorScheme;

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  Color get appBackground =>
      isDarkMode ? AppColors.background : AppColors.lightBackground;

  Color get appSurface =>
      isDarkMode ? AppColors.surface : AppColors.lightSurface;

  Color get appSurfaceAlt =>
      isDarkMode ? AppColors.surfaceAlt : const Color(0xFFF3EEE8);

  Color get appBorder =>
      isDarkMode ? AppColors.border : AppColors.lightBorder;

  Color get appDivider =>
      isDarkMode ? AppColors.divider : AppColors.lightBorder;

  Color get appTextPrimary =>
      isDarkMode ? AppColors.textPrimary : AppColors.lightTextPrimary;

  Color get appTextSecondary =>
      isDarkMode ? AppColors.textSecondary : AppColors.lightTextSecondary;

  Color get appPrimary => AppColors.primary;
  Color get appPrimarySoft => AppColors.primarySoft;
  Color get appDanger => AppColors.danger;
  Color get appSuccess => AppColors.success;
  Color get appWarning => AppColors.warning;
}