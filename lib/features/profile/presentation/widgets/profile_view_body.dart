import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:marketii/features/profile/presentation/widgets/profile_bottom_section.dart';
import 'package:marketii/features/profile/presentation/widgets/profile_image_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:marketii/core/constants/app_assets.dart';

class ProfileViewBody extends StatelessWidget {
  const ProfileViewBody({super.key});
  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 30),
      child: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Center(
                    child: isDarkTheme
                        ? Image.asset(AppAssets.ellipseShapeDark)
                        : Image.asset(AppAssets.ellipseShapeLight),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const ProfileImageWidget(),

                      Text(
                        'Fayza Ahmed',
                        style: AppTextStyles.sectionTitle20_600.copyWith(
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        '@fayzaahmed',
                        style: AppTextStyles.bodyMedium16_500.copyWith(
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 30),
              const ProfileBottomSection(),
            ],
          ),
        ),
      ),
    );
  }
}
