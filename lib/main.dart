import 'package:marketii/core/di/service_locator.dart';
import 'package:marketii/core/routing/app_router.dart';
import 'package:marketii/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  configureDependencies();
  runApp(const Marketi());
}

class Marketi extends StatelessWidget {
  const Marketi({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Marketi',
      routerConfig: AppRouter.router,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.appLightTheme,
    );
  }
}
