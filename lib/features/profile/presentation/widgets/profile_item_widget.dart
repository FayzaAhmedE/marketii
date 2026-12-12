import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class ProfileItemWidget extends StatelessWidget {
  const ProfileItemWidget({
    super.key,
    required this.onPressed,
    required this.text,
    required this.prefixicon,
    this.suffixWidget,
    this.iconColor = AppColors.primaryDark,
  });

  final void Function()? onPressed;
  final String text;
  final Widget? prefixicon;
  final Widget? suffixWidget;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        prefixicon!,
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.bodyMedium16_500.copyWith(
              color: isDarkTheme ? Colors.white : AppColors.primaryDark,
            ),
          ),
        ),
        suffixWidget ??
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: AppColors.lightBlue),
                ),
                child: IconButton(
                  onPressed: onPressed,
                  icon: Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: isDarkTheme ? Colors.white : iconColor,
                  ),
                ),
              ),
            ),
      ],
    );
  }
}
