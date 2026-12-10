import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/di/service_locator.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/features/auth/presentation/view_model/login_cubit/login_cubit_cubit.dart';
import 'package:marketii/features/auth/presentation/widgets/login_view_body.dart';
import 'package:material_ui/material_ui.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => serviceLocator<LoginCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.lightBlue),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                AppStrings.skip,
                style: TextStyle(
                  color: AppColors.primaryBlue,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          scrolledUnderElevation: 0,
        ),
        body: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: LoginViewBody(),
        ),
      ),
    );
  }
}
