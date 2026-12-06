import 'package:go_router/go_router.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/features/auth/presentation/views/login_view.dart';
import 'package:marketii/features/auth/presentation/views/signup_view.dart';
import 'package:marketii/features/on_boarding/presentation/views/onboarding_view.dart';
import 'package:marketii/features/splash/presentation/views/splash_view.dart';

abstract final class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) {
          return SplashView();
        },
      ),
      GoRoute(
        path: AppRoutes.onBoarding,
        builder: (context, state) {
          return OnboardingView();
        },
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) {
          return SignUpView();
        },
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) {
          return LoginView();
        },
        
      ),
    ],
  );
}
