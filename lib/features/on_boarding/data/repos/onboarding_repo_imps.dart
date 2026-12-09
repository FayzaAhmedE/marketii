import 'package:injectable/injectable.dart';
import 'package:marketii/features/on_boarding/data/repos/onboarding_repo.dart';
import 'package:shared_preferences/shared_preferences.dart';

@LazySingleton(as: OnboardingRepo)
class OnboardingRepoImps implements OnboardingRepo {
  final SharedPreferences preference;

  OnboardingRepoImps({required this.preference});
  @override
  bool hasSeenOnboarding() {
    return preference.getBool('hasSeen') ?? false;
  }

  @override
  Future<void> setCompleteOnboarding() async {
    await preference.setBool('hasSeen', true);
  }
}
