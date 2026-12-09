import 'package:marketii/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class PageDotsIndicators extends StatelessWidget {
  const PageDotsIndicators({super.key, required this.currentIndex});
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [dotIndicator(0), dotIndicator(1), dotIndicator(2)],
    );
  }

  Widget dotIndicator(int index) {
    bool isActive = (index == currentIndex);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: isActive ? 20 : 16,
        height: isActive ? 20 : 16,
        decoration: BoxDecoration(
          color: isActive ? AppColors.primaryDark : AppColors.lightBlue,
          borderRadius: BorderRadius.circular(999),
        ),
      ),
    );
  }
}
