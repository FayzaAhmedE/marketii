import 'package:go_router/go_router.dart';
import 'package:marketii/core/di/service_locator.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/features/splash/presentation/view_model/splash_destination.dart';
import 'package:marketii/features/splash/presentation/view_model/splash_view_model.dart';
import 'package:marketii/features/splash/presentation/widgets/splash_view_body.dart';
import 'package:material_ui/material_ui.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  late final SplashViewModel viewModel;

  @override
  void initState() {
    super.initState();
    viewModel = serviceLocator.get<SplashViewModel>();
    startSplash();
  }

  Future<void> startSplash() async {
    final destination = await viewModel.initialize();

    if (!mounted) return;

    switch (destination) {
      case SplashDestination.onboarding:
        context.go(AppRoutes.onBoarding);
        
      case SplashDestination.login:
        context.go(AppRoutes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: SplashViewBody());
  }
}
