import 'package:go_router/go_router.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/features/auth/presentation/widgets/signup_view_body.dart';
import 'package:material_ui/material_ui.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading : false,
        title: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: BoxBorder.all(color: AppColors.lightBlue),
          ),
          child: IconButton(
            onPressed: () {
              context.pop();
            },
            icon: Icon(Icons.arrow_back_ios_sharp),
            iconSize: 20,
          ),
        ),
        scrolledUnderElevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: const SignUpViewBody(),
      ),
    );
  }
}
