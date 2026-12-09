import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:marketii/core/widgets/text_form_field_widget.dart';
import 'package:material_ui/material_ui.dart';

class ForgetPasswordEmailViewBody extends StatelessWidget {
  const ForgetPasswordEmailViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 44),
          Image.asset(AppAssets.forgotPasswordEmail),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 22),
            child: Text(
              AppStrings.forgotPasswordEmailDesc,
              style: AppTextStyles.bodyMedium16_500,
              textAlign: TextAlign.center,
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              AppStrings.emailLabel,
              style: AppTextStyles.style12_500.copyWith(fontSize: 12),
            ),
          ),
          const TextFormFieldWidget(
            hint: AppStrings.emailHint,
            icon: AppAssets.emailIcon,
          ),
          const SizedBox(height: 22),
          CustomElevatedButton(
            text: AppStrings.sendCode,
            bgColor: AppColors.primaryBlue,
            textColor: AppColors.buttonLabel,
            onPressed: () {
              context.push(AppRoutes.verificationCodeEmail);
            },
          ),
        ],
      ),
    );
  }
}
