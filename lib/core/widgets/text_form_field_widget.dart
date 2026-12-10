import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class TextFormFieldWidget extends StatelessWidget {
  const TextFormFieldWidget({
    super.key,
    required this.hint,
    this.onChanged,
    required this.icon,
    this.obscureText = false,
    this.onIconPressed,
    this.validator,
    this.suffixIcon,
    this.textInputType = TextInputType.text,
    this.suffixIconColor, 
    this.controller,
  });

  final String hint;
  final Function(String)? onChanged;
  final String icon;
  final IconData? suffixIcon;
  final bool obscureText;
  final VoidCallback? onIconPressed;
  final String? Function(String?)? validator;
  final TextInputType textInputType;
  final Color? suffixIconColor;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        keyboardType: textInputType,
        onChanged: onChanged,
        validator: validator,
        controller: controller,
        obscureText: obscureText,
        style: const TextStyle(color: AppColors.textField),
        decoration: InputDecoration(
          suffixIcon: suffixIcon != null
              ? IconButton(
                  onPressed: onIconPressed,
                  icon: Icon(suffixIcon, size: 18),
                )
              : null,
          suffixIconColor: suffixIconColor,
          prefixIcon: Image.asset(icon, width: 16),
          hintText: hint,
          hintStyle: AppTextStyles.textStyle12_400,
          border: const OutlineInputBorder(),
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.lightBlue),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.green),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
          errorBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
      ),
    );
  }
}
