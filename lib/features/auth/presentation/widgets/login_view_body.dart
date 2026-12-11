import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:marketii/core/widgets/custom_snack_bar.dart';
import 'package:marketii/core/widgets/text_form_field_widget.dart';
import 'package:marketii/core/widgets/social_media_widget.dart';
import 'package:marketii/features/auth/data/models/login_request_model.dart';
import 'package:marketii/features/auth/presentation/view_model/login_cubit/login_cubit_cubit.dart';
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
    BlocProvider.of<LoginCubit>(context).login(loginModel);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginCubitState>(
      listener: (context, state) {
        if (state is LoginCubitFailure) {
          CustomSnackBar.showCustomSnackBar(
            context,
            state.errMsg,
            backgroundColor: AppColors.danger,
            icon: Icons.dangerous_outlined,
          );
        } else if (state is LoginCubitSuccess) {
          CustomSnackBar.showCustomSnackBar(
            context,
            "Login success",
            backgroundColor: Colors.green,
            icon: Icons.check_circle_outline,
          );
          context.go(AppRoutes.home);
        }
      },
      builder: (context, state) {
        final isLoading = state is LoginCubitLoading;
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
                  // final isLoading = state is LoginCubitLoading;

                  SizedBox(
                    width: double.infinity,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CustomElevatedButton(
                          text: isLoading ? '' : AppStrings.logIn,
                          bgColor: AppColors.primaryBlue,
                          textColor: AppColors.buttonLabel,
                          onPressed: isLoading ? () {} : onLoginPressed,
                        ),
                        if (isLoading)
                          const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.4,
                              color: AppColors.buttonLabel,
                            ),
                          ),
                      ],
                    ),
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
      },
    );
  }
}
