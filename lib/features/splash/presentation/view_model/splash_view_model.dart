import 'package:injectable/injectable.dart';
import 'package:marketii/core/di/service_locator.dart';
import 'package:marketii/features/on_boarding/data/repos/onboarding_repo.dart';
import 'package:marketii/features/splash/presentation/view_model/splash_destination.dart';

@injectable
class SplashViewModel {
  var hasSeen = serviceLocator<OnboardingRepo>().hasSeenOnboarding();

  Future<SplashDestination> initialize() async {
    await Future.delayed(Duration(seconds: 3));

    if (hasSeen) {
      return SplashDestination.signUp;
    } else {
      return SplashDestination.onboarding;
    }
  }
}
