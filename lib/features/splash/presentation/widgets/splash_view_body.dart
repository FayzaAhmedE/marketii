import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/utilities/extensions.dart';
import 'package:material_ui/material_ui.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(
          child: Image.asset(
            AppAssets.logo,
            width: context.screenWidth * 0.7,
            height: context.screenHeight * 0.5,
          ),
        ),
      ],
    );
  }
}
