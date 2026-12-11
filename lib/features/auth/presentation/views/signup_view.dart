import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:marketii/core/di/service_locator.dart';
import 'package:marketii/features/auth/presentation/view_model/signup_cubit/sign_up_cubit_cubit.dart';
import 'package:marketii/features/auth/presentation/widgets/arrow_back_icon_widget.dart';
import 'package:marketii/features/auth/presentation/widgets/signup_view_body.dart';
import 'package:material_ui/material_ui.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => serviceLocator<SignUpCubit>(),
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: ArrowBackIconWidget(
            onPressed: () {
              context.pop();
            },
          ),
          scrolledUnderElevation: 0,
        ),
        body: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: SignUpViewBody(),
        ),
      ),
    );
  }
}
