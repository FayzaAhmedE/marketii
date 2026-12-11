import 'package:go_router/go_router.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/features/auth/presentation/views/congratulations_view.dart';
import 'package:marketii/features/auth/presentation/views/create_new_password_view.dart';
import 'package:marketii/features/auth/presentation/views/forget_password_email_view.dart';
import 'package:marketii/features/auth/presentation/views/forget_password_phone_view.dart';
import 'package:marketii/features/auth/presentation/views/login_view.dart';
import 'package:marketii/features/auth/presentation/views/signup_view.dart';
import 'package:marketii/features/auth/presentation/views/verification_code_email_view.dart';
import 'package:marketii/features/auth/presentation/views/verification_code_phone_view.dart';
import 'package:marketii/features/home/presentation/views/home_view.dart';
import 'package:marketii/features/on_boarding/presentation/views/onboarding_view.dart';
import 'package:marketii/features/profile/presentation/views/profile_view.dart';
import 'package:marketii/features/splash/presentation/views/splash_view.dart';

abstract final class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) {
          return const SplashView();
        },
      ),
      GoRoute(
        path: AppRoutes.onBoarding,
        builder: (context, state) {
          return const OnboardingView();
        },
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) {
          return const LoginView();
        },
      ),
      GoRoute(
        path: AppRoutes.signup,
        builder: (context, state) {
          return const SignUpView();
        },
      ),
      GoRoute(
        path: AppRoutes.forgetPasswordWithPhone,
        builder: (context, state) {
          return const ForgetPasswordPhoneView();
        },
      ),
      GoRoute(
        path: AppRoutes.forgetPasswordWithEmail,
        builder: (context, state) {
          return const ForgetPasswordEmailView();
        },
      ),
      GoRoute(
        path: AppRoutes.verificationCodeEmail,
        builder: (context, state) {
          return const VerificationCodeEmailView();
        },
      ),
      GoRoute(
        path: AppRoutes.verificationCodePhone,
        builder: (context, state) {
          return const VerificationCodePhoneView();
        },
      ),
      GoRoute(
        path: AppRoutes.createNewPassword,
        builder: (context, state) {
          return const CreateNewPasswordView();
        },
      ),
      GoRoute(
        path: AppRoutes.congratulations,
        builder: (context, state) {
          return const CongratulationsView();
        },
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) {
          return const HomeView();
        },
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (context, state) {
          return const ProfileView();
        },
      ),
    ],
  );
}
