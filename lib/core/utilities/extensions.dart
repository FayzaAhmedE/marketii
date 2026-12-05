import 'package:material_ui/material_ui.dart';

extension ContextExtensions on BuildContext {
  // Screen Dimensions
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;
}
