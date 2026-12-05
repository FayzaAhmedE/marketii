import 'package:injectable/injectable.dart';
import 'package:marketii/features/splash/presentation/view_model/splash_destination.dart';

@injectable
class SplashViewModel {
  Future<SplashDestination> initialize() async {
    await Future.delayed(Duration(seconds: 3));

    return SplashDestination.onboarding;
  }
}
