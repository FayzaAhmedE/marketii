import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:marketii/core/widgets/text_form_field_widget.dart';
import 'package:marketii/core/widgets/social_media_widget.dart';
import 'package:material_ui/material_ui.dart';

class SignUpViewBody extends StatefulWidget {
  const SignUpViewBody({super.key});

  @override
  State<SignUpViewBody> createState() => _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<SignUpViewBody> {
  bool isObsecurePassword = true;
  bool isObsecureComfirmPassword = true;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Image.asset(AppAssets.logo, width: 187),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                AppStrings.yourNameLabel,
                style: AppTextStyles.style12_500.copyWith(fontSize: 12),
              ),
            ),
            const TextFormFieldWidget(
              hint: AppStrings.fullNameHint,
              icon: AppAssets.nameIcon,
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                AppStrings.usernameHint,
                style: AppTextStyles.style12_500.copyWith(fontSize: 12),
              ),
            ),
            const TextFormFieldWidget(
              hint: AppStrings.usernameLabel,
              icon: AppAssets.userIcon,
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
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                AppStrings.passwordLabel,
                style: AppTextStyles.style12_500.copyWith(fontSize: 12),
              ),
            ),
            TextFormFieldWidget(
              hint: AppStrings.passwordLabel,
              icon: AppAssets.passwordIcon,
              suffixIcon: isObsecurePassword
                  ? Icons.visibility_off
                  : Icons.visibility,
              suffixIconColor: AppColors.primaryDark,
              obscureText: isObsecurePassword,
              onIconPressed: () {
                setState(() {
                  isObsecurePassword = !isObsecurePassword;
                });
              },
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                AppStrings.confirmPasswordLabel,
                style: AppTextStyles.style12_500.copyWith(fontSize: 12),
              ),
            ),
            TextFormFieldWidget(
              hint: AppStrings.passwordLabel,
              icon: AppAssets.passwordIcon,
              suffixIcon: isObsecureComfirmPassword
                  ? Icons.visibility_off
                  : Icons.visibility,
              suffixIconColor: AppColors.primaryDark,
              obscureText: isObsecureComfirmPassword,
              onIconPressed: () {
                setState(() {
                  isObsecureComfirmPassword = !isObsecureComfirmPassword;
                });
              },
            ),

            CustomElevatedButton(
              text: AppStrings.signUp,
              bgColor: AppColors.primaryBlue,
              textColor: AppColors.buttonLabel,
              onPressed: () {},
            ),

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Align(
                alignment: Alignment.center,
                child: Text(
                  AppStrings.orContinueWith,
                  style: AppTextStyles.textStyle12_400.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ),
            const SocialMediaWidget(),
          ],
        ),
      ),
    );
  }
}
