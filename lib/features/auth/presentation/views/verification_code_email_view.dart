import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/features/auth/presentation/widgets/arrow_back_icon_widget.dart';
import 'package:marketii/features/auth/presentation/widgets/verification_code_email_view_body.dart';
import 'package:material_ui/material_ui.dart';

class VerificationCodeEmailView extends StatelessWidget {
  const VerificationCodeEmailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            ArrowBackIconWidget(
              onPressed: () {
                context.pop();
              },
            ),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                AppStrings.verificationCodeTitle,
                style: AppTextStyles.bodyMedium16_500,
              ),
            ),
          ],
        ),
      ),

      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 22),
        child: VerificationCodeEmailViewBody(),
      ),
    );
  }
}
