import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:material_ui/material_ui.dart';

class CongratulationsViewBody extends StatelessWidget {
  const CongratulationsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 44),
          Image.asset(AppAssets.congratulations),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 22),
            child: Text(
              AppStrings.congratulationsTitle,
              style: AppTextStyles.bodyMedium16_500,
              textAlign: TextAlign.center,
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 22),
            child: Text(
              AppStrings.passwordUpdatedDesc,
              style: AppTextStyles.bodyMedium16_500,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 22),
          CustomElevatedButton(
            text: AppStrings.logIn,
            bgColor: AppColors.primaryBlue,
            textColor: AppColors.buttonLabel,
            onPressed: () {
              context.push(AppRoutes.login);
            },
          ),
        ],
      ),
    );
  }
}
