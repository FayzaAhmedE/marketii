import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:marketii/core/widgets/text_form_field_widget.dart';
import 'package:marketii/features/auth/presentation/views/utils/validate_form.dart';
import 'package:material_ui/material_ui.dart';

class ForgetPasswordEmailViewBody extends StatefulWidget {
  const ForgetPasswordEmailViewBody({super.key});

  @override
  State<ForgetPasswordEmailViewBody> createState() =>
      _ForgetPasswordEmailViewBodyState();
}

class _ForgetPasswordEmailViewBodyState
    extends State<ForgetPasswordEmailViewBody> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void onSendCodePressed() {
    bool isValidate = formKey.currentState!.validate();
    if (!isValidate) return;
    context.push(AppRoutes.verificationCodeEmail);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteractionIfError,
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
            TextFormFieldWidget(
              controller: emailController,
              hint: AppStrings.emailHint,
              icon: AppAssets.emailIcon,
              validator: ValidateForm.validateEmail,
            ),
            const SizedBox(height: 22),
            CustomElevatedButton(
              text: AppStrings.sendCode,
              bgColor: AppColors.primaryBlue,
              textColor: AppColors.buttonLabel,
              onPressed: onSendCodePressed,
            ),
          ],
        ),
      ),
    );
  }
}
