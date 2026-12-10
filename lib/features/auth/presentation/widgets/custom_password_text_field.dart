import 'package:marketii/core/constants/app_assets.dart';
import 'package:marketii/core/theme/app_colors.dart';
import 'package:marketii/core/widgets/text_form_field_widget.dart';
import 'package:material_ui/material_ui.dart';

class CustomPasswordTextField extends StatefulWidget {
  const CustomPasswordTextField({
    super.key,
    this.onChanged,
    required this.hint,
    this.validator, this.controller,
  });
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final String hint;

  @override
  State<CustomPasswordTextField> createState() =>
      _CustomPasswordTextFieldState();
}

class _CustomPasswordTextFieldState extends State<CustomPasswordTextField> {
  bool isObsecurePassword = true;
  @override
  Widget build(BuildContext context) {
    return TextFormFieldWidget(
      hint: widget.hint,
      icon: AppAssets.passwordIcon,
      suffixIcon: isObsecurePassword ? Icons.visibility_off : Icons.visibility,
      suffixIconColor: AppColors.primaryDark,
      obscureText: isObsecurePassword,
      onChanged: widget.onChanged,
      validator: widget.validator,
      controller: widget.controller,
      onIconPressed: () {
        setState(() {
          isObsecurePassword = !isObsecurePassword;
        });
      },
    );
  }
}
