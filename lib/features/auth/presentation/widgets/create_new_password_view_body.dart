import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:marketii/features/auth/presentation/views/utils/validate_form.dart';
import 'package:marketii/features/auth/presentation/widgets/custom_password_text_field.dart';
import 'package:material_ui/material_ui.dart';

class CreateNewPasswordViewBody extends StatefulWidget {
  const CreateNewPasswordViewBody({super.key});

  @override
  State<CreateNewPasswordViewBody> createState() =>
      _CreateNewPasswordViewBodyState();
}

class _CreateNewPasswordViewBodyState extends State<CreateNewPasswordViewBody> {
  final formKey = GlobalKey<FormState>();
  final confirmPasswordController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void onSavePasswordPressed() {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;
    context.push(AppRoutes.congratulations);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Form(
          key: formKey,
          autovalidateMode: AutovalidateMode.onUserInteractionIfError,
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
              CustomPasswordTextField(
                hint: AppStrings.passwordLabel,
                controller: passwordController,
                validator: ValidateForm.validatePassword,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  AppStrings.confirmPasswordLabel,
                  style: AppTextStyles.style12_500.copyWith(fontSize: 12),
                ),
              ),
              CustomPasswordTextField(
                hint: AppStrings.confirmPasswordLabel,
                controller: confirmPasswordController,
                validator: ValidateForm.validateConfirmPassword,
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 22),
                child: CustomElevatedButton(
                  text: AppStrings.savePassword,
                  bgColor: AppColors.primaryBlue,
                  textColor: AppColors.buttonLabel,
                  onPressed: onSavePasswordPressed,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
