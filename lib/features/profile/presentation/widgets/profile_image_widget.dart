import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ProfileImageWidget extends StatelessWidget {
  const ProfileImageWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        const CircleAvatar(
          backgroundColor: AppColors.primaryBlue,
          radius: 60,
          child: CircleAvatar(
            backgroundColor: AppColors.surface,
            radius: 57,
            child: CircleAvatar(
              radius: 54,
              backgroundImage: AssetImage(AppAssets.account),
            ),
          ),
        ),
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(999),
          ),
          child: SizedBox(
            width: 10,
            child: Image.asset(AppAssets.addImage,),
          ),
        ),
      ],
    );
  }
}
