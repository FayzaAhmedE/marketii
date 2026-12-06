import 'package:marketii/core/constants/app_assets.dart';
import 'package:material_ui/material_ui.dart';

class SocialMediaWidget extends StatelessWidget {
  const SocialMediaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 100),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {},
            child: SizedBox(
              width: 40,
              child: Image.asset(AppAssets.googleIcon),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GestureDetector(
              onTap: () {},
              child: SizedBox(
                width: 40,
                child: Image.asset(AppAssets.appleIcon),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {},
            child: SizedBox(
              width: 40,
              child: Image.asset(AppAssets.facebookIcon),
            ),
          ),
        ],
      ),
    );
  }
}
