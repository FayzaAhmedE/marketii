import 'package:marketii/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ArrowBackIconWidget extends StatelessWidget {
  const ArrowBackIconWidget({super.key, this.onPressed});
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: BoxBorder.all(color: AppColors.lightBlue),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: const Icon(Icons.arrow_back_ios_sharp),
        iconSize: 20,
      ),
    );
  }
}
