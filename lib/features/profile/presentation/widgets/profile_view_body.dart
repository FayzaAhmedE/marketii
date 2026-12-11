import 'package:material_ui/material_ui.dart';
import 'package:marketii/core/constants/app_assets.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      // mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            Center(child: Image.asset(AppAssets.ellipseShapeLight)),
            Column(
              children: [
                CircleAvatar(child: Image.asset(AppAssets.imagesPath)),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
