import 'package:go_router/go_router.dart';
import 'package:marketii/features/auth/presentation/widgets/arrow_back_icon_widget.dart';
import 'package:marketii/features/auth/presentation/widgets/congratulations_view_body.dart';
import 'package:material_ui/material_ui.dart';

class CongratulationsView extends StatelessWidget {
  const CongratulationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: ArrowBackIconWidget(
          onPressed: () {
            context.pop();
          },
        ),
        scrolledUnderElevation: 0,
      ),
      body: const Padding(
        padding: EdgeInsets.symmetric(horizontal: 15),
        child: CongratulationsViewBody(),
      ),
    );
  }
}
