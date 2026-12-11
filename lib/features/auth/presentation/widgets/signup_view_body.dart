import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:marketii/core/widgets/custom_snack_bar.dart';
import 'package:marketii/core/widgets/social_media_widget.dart';
import 'package:marketii/core/widgets/text_form_field_widget.dart';
import 'package:marketii/features/auth/data/models/signup_request_model.dart';
import 'package:marketii/features/auth/presentation/view_model/signup_cubit/sign_up_cubit_cubit.dart';
import 'package:marketii/features/auth/presentation/views/utils/validate_form.dart';
import 'package:marketii/features/auth/presentation/widgets/custom_password_text_field.dart';
import 'package:material_ui/material_ui.dart';

class SignUpViewBody extends StatefulWidget {
  const SignUpViewBody({super.key});

  @override
  State<SignUpViewBody> createState() => _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<SignUpViewBody> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void onSignUpPressed() {
    final isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    final requestModel = SignupRequestModel(
      name: nameController.text.trim(),
      phone: phoneController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text,
      confirmPassword: confirmPasswordController.text,
    );
    BlocProvider.of<SignUpCubit>(context).signUp(requestModel);
    debugPrint(requestModel.toJson().toString());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignUpCubit, SignUpCubitState>(
      listener: (context, state) {
        if (state is SignUpCubitFailure) {
          CustomSnackBar.showCustomSnackBar(
            context,
            state.errMsg,
            icon: Icons.dangerous_outlined,
            backgroundColor: AppColors.danger,
          );
        } else if (state is SignUpCubitSuccess) {
          CustomSnackBar.showCustomSnackBar(
            context,
            "Account created successfully",
            backgroundColor: Colors.green,
            icon: Icons.check_circle_outline,
          );
          context.go(AppRoutes.login);
        }
      },
      builder: (context, state) {
        bool isLoading = state is SignUpCubitLoading;
        return SafeArea(
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              autovalidateMode: AutovalidateMode.onUserInteractionIfError,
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
                  TextFormFieldWidget(
                    controller: nameController,
                    hint: AppStrings.fullNameHint,
                    icon: AppAssets.nameIcon,
                    validator: ValidateForm.validateName,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      AppStrings.usernameHint,
                      style: AppTextStyles.style12_500.copyWith(fontSize: 12),
                    ),
                  ),
                  TextFormFieldWidget(
                    controller: usernameController,
                    hint: AppStrings.usernameLabel,
                    icon: AppAssets.userIcon,
                    validator: ValidateForm.validateUsername,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      AppStrings.phoneNumberLabel,
                      style: AppTextStyles.style12_500.copyWith(fontSize: 12),
                    ),
                  ),
                  TextFormFieldWidget(
                    controller: phoneController,
                    hint: AppStrings.phoneNumberHint,
                    icon: AppAssets.phoneIcon,
                    textInputType: TextInputType.number,
                    validator: ValidateForm.validatePhoneNumber,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      AppStrings.emailLabel,
                      style: AppTextStyles.style12_500.copyWith(fontSize: 12),
                    ),
                  ),
                  TextFormFieldWidget(
                    controller: emailController,
                    hint: AppStrings.emailHint,
                    icon: AppAssets.emailIcon,
                    validator: ValidateForm.validateEmail,
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      AppStrings.passwordLabel,
                      style: AppTextStyles.style12_500.copyWith(fontSize: 12),
                    ),
                  ),
                  CustomPasswordTextField(
                    controller: passwordController,
                    hint: AppStrings.passwordLabel,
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
                    controller: confirmPasswordController,
                    hint: AppStrings.confirmPasswordLabel,
                    validator: (value) => ValidateForm.validateConfirmPassword(
                      value,
                      password: passwordController.text,
                    ),
                  ),
                  SizedBox(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CustomElevatedButton(
                          text: isLoading ? '' : AppStrings.signUp,
                          bgColor: AppColors.primaryBlue,
                          textColor: AppColors.buttonLabel,
                          onPressed: isLoading ? () {} : onSignUpPressed,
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
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
