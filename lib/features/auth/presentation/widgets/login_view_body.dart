import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:marketii/core/widgets/text_form_field_widget.dart';
import 'package:marketii/core/widgets/social_media_widget.dart';
import 'package:marketii/features/auth/data/models/login_request_model.dart';
import 'package:marketii/features/auth/presentation/views/utils/validate_form.dart';
import 'package:marketii/features/auth/presentation/widgets/custom_password_text_field.dart';
import 'package:marketii/features/auth/presentation/widgets/remember_me_check_box.dart';
import 'package:material_ui/material_ui.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});
  @override
  State<LoginViewBody> createState() => _LoginViewBodyState();
}

class _LoginViewBodyState extends State<LoginViewBody> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void onLoginPressed() {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;
    final loginModel = LoginRequestModel(
      email: emailController.text.trim(),
      password: passwordController.text,
    );
    debugPrint(loginModel.toJson().toString());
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
              Image.asset(AppAssets.logo, width: 272),
              TextFormFieldWidget(
                hint: AppStrings.usernameOrEmailHint,
                icon: AppAssets.emailIcon,
                controller: emailController,
                validator: ValidateForm.validateEmail,
              ),

              CustomPasswordTextField(
                hint: AppStrings.passwordLabel,
                controller: passwordController,
                validator: ValidateForm.validatePassword,
              ),

              Row(
                children: [
                  const RememberMeCheckBox(),
                  Text(
                    AppStrings.rememberMe,
                    style: AppTextStyles.textStyle12_400.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      context.push(AppRoutes.forgetPasswordWithPhone);
                    },
                    child: Text(
                      AppStrings.forgotPasswordQuestion,
                      style: AppTextStyles.textStyle12_400.copyWith(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              CustomElevatedButton(
                text: AppStrings.logIn,
                bgColor: AppColors.primaryBlue,
                textColor: AppColors.buttonLabel,
                onPressed: onLoginPressed,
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
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 9),
                child: Align(
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppStrings.newToMarketiPrefix,
                        style: AppTextStyles.textStyle12_400.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          context.push(AppRoutes.signup);
                        },
                        child: Text(
                          AppStrings.register,
                          style: AppTextStyles.textStyle12_400.copyWith(
                            color: AppColors.primaryBlue,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
