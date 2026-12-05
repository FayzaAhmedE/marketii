import 'package:marketii/features/splash/presentation/view_model/splash_destination.dart';

class SplashViewModel {
  Future<SplashDestination> initialize() async {
    await Future.delayed(Duration(seconds: 3));

    return SplashDestination.onboarding;
  }
}
