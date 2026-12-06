import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/di/service_locator.dart';
import 'package:marketii/core/routing/app_routes.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/widgets/custom_elevated_button.dart';
import 'package:marketii/features/on_boarding/data/models/onboarding_model.dart';
import 'package:marketii/features/on_boarding/data/repos/onboarding_repo.dart';
import 'package:marketii/features/on_boarding/data/repos/onboarding_repo_imps.dart';
import 'package:marketii/features/on_boarding/presentation/widgets/onboarding_view_body.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  late final PageController pageController;
  int currentIndex = 0;

  Future<void> completeOnboarding() async {
    await serviceLocator<OnboardingRepo>().setCompleteOnboarding();

    if (!mounted) return;

    context.go(AppRoutes.signup);
  }

  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: 0, viewportFraction: 1);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                scrollDirection: Axis.horizontal,
                controller: pageController,
                itemCount: kOnboardingPages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingViewBody(
                    onBoardingPage: kOnboardingPages[index],
                    currentIndex: index,
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              child: CustomElevatedButton(
                bgColor: AppColors.primaryBlue,
                textColor: AppColors.buttonLabel,
                text: AppStrings.next,
                onPressed: () {
                  if (currentIndex == kOnboardingPages.length - 1) {
                    completeOnboarding();
                  } else {
                    pageController.nextPage(
                      duration: Duration(milliseconds: 600),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
