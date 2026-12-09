import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:marketii/core/widgets/text_form_field_widget.dart';
import 'package:material_ui/material_ui.dart';

class ForgetPasswordPhoneViewBody extends StatelessWidget {
  const ForgetPasswordPhoneViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 44),
          Image.asset(AppAssets.forgotPasswordPhone),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 22),
            child: Text(
              AppStrings.forgotPasswordPhoneDesc,
              style: AppTextStyles.bodyMedium16_500,
              textAlign: TextAlign.center,
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              AppStrings.phoneNumberLabel,
              style: AppTextStyles.style12_500.copyWith(fontSize: 12),
            ),
          ),
          const TextFormFieldWidget(
            hint: AppStrings.phoneNumberHint,
            icon: AppAssets.phoneIcon,
          ),
          const SizedBox(height: 22),
          CustomElevatedButton(
            text: AppStrings.sendCode,
            bgColor: AppColors.primaryBlue,
            textColor: AppColors.buttonLabel,
            onPressed: () {
              context.push(AppRoutes.verificationCodePhone);
            },
          ),
          const SizedBox(height: 22),
          InkWell(
            onTap: () {
              context.push(AppRoutes.forgetPasswordWithEmail);
            },
            child: Text(
              AppStrings.tryAnotherWay,
              style: AppTextStyles.bodyMedium16_500.copyWith(
                color: AppColors.primaryBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
