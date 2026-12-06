import 'package:marketii/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppTextStyles {
  static const TextStyle sectionTitle20_600 = TextStyle(
    color: AppColors.primaryDark,
    fontWeight: FontWeight.w600,
    fontSize: 20,
  );
  static const TextStyle bodyLarge24_500 = TextStyle(
    color: AppColors.primaryDark,
    fontWeight: FontWeight.w500,
    fontSize: 24,
    height: 1.36,
  );
  static const TextStyle bodyMedium16_500 = TextStyle(
    color: AppColors.textSecondary,
    fontWeight: FontWeight.w500,
    fontSize: 16,
    height: 1.36,
  );
  static const TextStyle style12_500 = TextStyle(
    color: AppColors.primaryDark,
    fontWeight: FontWeight.w500,
    fontSize: 12,
    height: 1.36,
  );
  static const TextStyle textStyle12_400 = TextStyle(
    color: AppColors.textField,
    fontWeight: FontWeight.w400,
    fontSize: 12,
    height: 1.34,
  );
  static const TextStyle buttonLabel = TextStyle(
    color: AppColors.buttonLabel,
    fontWeight: FontWeight.w500,
    fontSize: 18,
    height: 1.34,
  );
}
