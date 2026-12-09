import 'package:flutter/widgets.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/core/utilities/extensions.dart';
import 'package:marketii/features/on_boarding/data/models/onboarding_model.dart';
import 'package:marketii/features/on_boarding/presentation/widgets/page_dots_indicators.dart';

class OnboardingViewBody extends StatelessWidget {
  const OnboardingViewBody({
    super.key,
    required this.onBoardingPage,
    required this.currentIndex,
  });

  final OnboardingModel onBoardingPage;
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: context.screenHeight * 0.09),
        Center(
          child: SizedBox(
            width: (currentIndex == 0) ? 344 : 265,
            height: 265,
            child: Image.asset(onBoardingPage.imgPath),
          ),
        ),
        const SizedBox(height: 40),
        PageDotsIndicators(currentIndex: currentIndex),
        const SizedBox(height: 26),
        Text(onBoardingPage.title, style: AppTextStyles.sectionTitle20_600),
        const SizedBox(height: 34),
        SizedBox(
          width: context.screenWidth * 0.72,
          // width: 208,
          child: Text(
            onBoardingPage.subtitle,
            style: AppTextStyles.bodyMedium16_500.copyWith(
              color: AppColors.primaryDark,
              fontSize: 14,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 22),
      ],
    );
  }
}
