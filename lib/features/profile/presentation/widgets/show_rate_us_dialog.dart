import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

void showRateUsDialog(BuildContext context) {
  int selectedRating = 0;

  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppStrings.rateUsQuestion,
                    style: AppTextStyles.bodyLarge24_500.copyWith(fontSize: 20),
                  ),
                  const SizedBox(height: 16),
                  Image.asset(AppAssets.logo, width: 120),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      final starIndex = index + 1;
                      final isFilled = starIndex <= selectedRating;
                      return IconButton(
                        onPressed: () {
                          setDialogState(() {
                            selectedRating = starIndex;
                          });
                        },
                        icon: Icon(
                          isFilled ? Icons.star : Icons.star_border_purple500,
                          color: AppColors.primaryDark,
                          size: 33,
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          AppStrings.cancel,
                          style: AppTextStyles.bodyMedium16_500.copyWith(
                            fontSize: 20,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text(
                          AppStrings.ok,
                          style: AppTextStyles.bodyLarge24_500.copyWith(
                            color: AppColors.primaryBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
