import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:marketii/core/widgets/text_form_field_widget.dart';
import 'package:marketii/core/widgets/social_media_widget.dart';
import 'package:marketii/features/auth/presentation/widgets/custom_password_text_field.dart';
import 'package:marketii/features/auth/presentation/widgets/remember_me_check_box.dart';
import 'package:material_ui/material_ui.dart';

class LoginViewBody extends StatefulWidget {
  const LoginViewBody({super.key});

  @override
  State<LoginViewBody> createState() => _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<LoginViewBody> {
  GlobalKey<FormState> key = GlobalKey();
  bool isObsecurePassword = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Form(
          child: Column(
            key: key,
            children: [
              Image.asset(AppAssets.logo, width: 272),

              const TextFormFieldWidget(
                hint: AppStrings.usernameOrEmailHint,
                icon: AppAssets.emailIcon,
              ),

              CustomPasswordTextField(
                hint: AppStrings.passwordLabel,
                onChanged: (value) {},
                validator: (value) {
                  return null;
                },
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
