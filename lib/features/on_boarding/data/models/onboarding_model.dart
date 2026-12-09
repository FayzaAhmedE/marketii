import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/constants/app_strings.dart';

class OnboardingModel {
  final String title;
  final String subtitle;
  final String imgPath;

  const OnboardingModel({
    required this.title,
    required this.subtitle,
    required this.imgPath,
  });
}

List<OnboardingModel> kOnboardingPages = [
  const OnboardingModel(
    title: AppStrings.onboardingTitle1,
    subtitle: AppStrings.onboardingDesc1,
    imgPath: AppAssets.onboarding1,
  ),
  const OnboardingModel(
    title: AppStrings.onboardingTitle2,
    subtitle: AppStrings.onboardingDesc2,
    imgPath: AppAssets.onboarding2,
  ),
  const OnboardingModel(
    title: AppStrings.onboardingTitle3,
    subtitle: AppStrings.onboardingDesc3,
    imgPath: AppAssets.onboarding3,
  ),
];
