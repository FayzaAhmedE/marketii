import 'package:go_router/go_router.dart';
import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/features/auth/presentation/widgets/arrow_back_icon_widget.dart';
import 'package:marketii/features/profile/presentation/widgets/profile_view_body.dart';
import 'package:material_ui/material_ui.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ArrowBackIconWidget(
              onPressed: () {
                context.pop();
              },
            ),
            // SizedBox(width: 30),
            const SizedBox(
              width: 250,
              child: Center(
                child: Text(
                  'My Profile',
                  style: AppTextStyles.sectionTitle20_600,
                ),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Stack(
              children: [Image.asset(AppAssets.cartIcon, width: 30)],
            ),
          ),
        ],
      ),
      body: const ProfileViewBody(),
    );
  }
}
