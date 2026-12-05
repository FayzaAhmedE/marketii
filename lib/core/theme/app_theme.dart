import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppTheme {
  static final ThemeData appLightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: AppColors.primaryBlue,
      error: AppColors.danger,
    ),
    fontFamily: AppAssets.poppinsFont,
    scaffoldBackgroundColor: AppColors.surface,
  );
  static final ThemeData appDarkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: Colors.white,
      error: AppColors.danger,
    ),
    fontFamily: AppAssets.poppinsFont,
    scaffoldBackgroundColor: AppColors.surface,
  );
}
