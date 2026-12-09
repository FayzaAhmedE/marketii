import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:marketii/core/widgets/text_form_field_widget.dart';
import 'package:marketii/core/widgets/social_media_widget.dart';
import 'package:material_ui/material_ui.dart';

class CreateNewPasswordViewBody extends StatefulWidget {
  const CreateNewPasswordViewBody({super.key});

  @override
  State<CreateNewPasswordViewBody> createState() =>
      _CreateNewPasswordViewBodyState();
}

class _CreateNewPasswordViewBodyState extends State<CreateNewPasswordViewBody> {
  bool isObsecurePassword = true;
  bool isObsecureComfirmPassword = true;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 44),
            Image.asset(AppAssets.createNewPassword),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 22),
              child: Text(
                AppStrings.newPasswordRule,
                style: AppTextStyles.bodyMedium16_500,
                textAlign: TextAlign.center,
              ),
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

            Padding(
              padding: const EdgeInsets.symmetric(vertical: 22),
              child: CustomElevatedButton(
                text: AppStrings.savePassword,
                bgColor: AppColors.primaryBlue,
                textColor: AppColors.buttonLabel,
                onPressed: () {
                  context.push(AppRoutes.congratulations);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
