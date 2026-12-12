import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:marketii/core/constants/app_strings.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/features/profile/presentation/view_model/theme_cubit/theme_cubit.dart';
import 'package:marketii/features/profile/presentation/widgets/profile_item_widget.dart';
import 'package:marketii/features/profile/presentation/widgets/show_rate_us_dialog.dart';
import 'package:material_ui/material_ui.dart';

class ProfileBottomSection extends StatefulWidget {
  const ProfileBottomSection({super.key});

  @override
  State<ProfileBottomSection> createState() => _ProfileBottomSectionState();
}

class _ProfileBottomSectionState extends State<ProfileBottomSection> {
  bool sendNotification = false;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProfileItemWidget(
          prefixicon: const Icon(Icons.person_outline_rounded, size: 22),
          text: AppStrings.accountPreferences,
          onPressed: () {},
        ),
        const Padding(
          padding: EdgeInsets.only(right: 22, left: 22, bottom: 8),
          child: Divider(color: AppColors.deviderColor, thickness: 0.7),
        ),
        ProfileItemWidget(
          prefixicon: const FaIcon(FontAwesomeIcons.creditCard, size: 22),
          text: AppStrings.subscriptionAndPayment,
          onPressed: () {},
        ),
        const Padding(
          padding: EdgeInsets.only(right: 22, left: 22, bottom: 8),
          child: Divider(color: AppColors.deviderColor, thickness: 0.7),
        ),
        ProfileItemWidget(
          prefixicon: const FaIcon(FontAwesomeIcons.bell, size: 22),
          text: AppStrings.appNotifications,
          suffixWidget: Switch(
            inactiveTrackColor: AppColors.textField,
            inactiveThumbColor: AppColors.surface,
            activeTrackColor: AppColors.primaryBlue,
            activeThumbColor: AppColors.buttonLabel,
            value: sendNotification,
            onChanged: (value) {
              setState(() {
                sendNotification = value;
              });
            },
          ),
          onPressed: () {},
        ),
        const Padding(
          padding: EdgeInsets.only(right: 22, left: 22, bottom: 8),
          child: Divider(color: AppColors.deviderColor, thickness: 0.7),
        ),
        BlocBuilder<ThemeCubit, ThemeMode>(
          builder: (context, themeMode) {
            final isDark = themeMode == ThemeMode.dark;
            return ProfileItemWidget(
              prefixicon: const Icon(Icons.dark_mode_outlined, size: 22),
              text: AppStrings.darkMode,
              suffixWidget: Switch(
                inactiveTrackColor: AppColors.textField,
                inactiveThumbColor: AppColors.surface,
                activeTrackColor: AppColors.primaryBlue,
                activeThumbColor: AppColors.buttonLabel,
                value: isDark,
                onChanged: (value) {
                  context.read<ThemeCubit>().toggleTheme(value);
                },
              ),
              onPressed: () {
                context.read<ThemeCubit>().toggleTheme(!isDark);
              },
            );
          },
        ),
        const Padding(
          padding: EdgeInsets.only(right: 22, left: 22, bottom: 8),
          child: Divider(color: AppColors.deviderColor, thickness: 0.7),
        ),
        ProfileItemWidget(
          prefixicon: const Icon(Icons.star_border_purple500, size: 22),
          text: AppStrings.rateUs,
          onPressed: () {
            showRateUsDialog(context);
          },
        ),
        const Padding(
          padding: EdgeInsets.only(right: 22, left: 22, bottom: 8),
          child: Divider(color: AppColors.deviderColor, thickness: 0.7),
        ),
        ProfileItemWidget(
          prefixicon: const FaIcon(FontAwesomeIcons.commentDots, size: 22),
          text: AppStrings.provideFeedback,
          onPressed: () {},
        ),
        const Padding(
          padding: EdgeInsets.only(right: 22, left: 22, bottom: 8),
          child: Divider(color: AppColors.deviderColor, thickness: 0.7),
        ),
        ProfileItemWidget(
          prefixicon: const FaIcon(
            FontAwesomeIcons.arrowRightFromBracket,
            size: 22,
            color: AppColors.danger,
          ),
          text: AppStrings.logOut,
          onPressed: () {},
        ),
      ],
    );
  }
}
