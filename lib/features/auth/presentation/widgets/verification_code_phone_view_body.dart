import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:marketii/core/widgets/text_form_field_widget.dart';
import 'package:marketii/features/auth/presentation/widgets/custom_pin_widget.dart';
import 'package:marketii/features/auth/presentation/widgets/resend_code_timer.dart';
import 'package:material_ui/material_ui.dart';

class VerificationCodePhoneViewBody extends StatelessWidget {
  const VerificationCodePhoneViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 44),
          Image.asset(AppAssets.verificationCodePhone),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 22),
            child: Text(
              AppStrings.enterFourDigitCode,
              style: AppTextStyles.bodyMedium16_500,
              textAlign: TextAlign.center,
            ),
          ),
          const CustomPinputWidget(),
          const SizedBox(height: 22),
          CustomElevatedButton(
            text: AppStrings.verifyCode,
            bgColor: AppColors.primaryBlue,
            textColor: AppColors.buttonLabel,
            onPressed: () {},
          ),
          const SizedBox(height: 22),
          ResendCodeTimerWidget(seconds: 60, onResend: () {}),
          const SizedBox(height: 22),
          InkWell(
            onTap: () {},
            child: Text(
              AppStrings.resendCode,
              style: AppTextStyles.bodyMedium16_500.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
