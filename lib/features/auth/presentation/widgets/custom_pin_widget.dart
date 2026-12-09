import 'package:marketii/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pinput/pinput.dart';

class CustomPinputWidget extends StatelessWidget {
  const CustomPinputWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Pinput(
      length: 4,
      defaultPinTheme: PinTheme(
        width: 64,
        height: 64,
        textStyle: const TextStyle(
          fontSize: 20,
          color: AppColors.primaryDark,
          fontWeight: FontWeight.w600,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.lightBlue),
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      preFilledWidget: Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Container(
            width: 18,
            height: 2,
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ),
      cursor: Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Container(
            width: 18,
            height: 2,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ),
    );
  }
}