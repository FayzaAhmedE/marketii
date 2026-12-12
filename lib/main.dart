import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:marketii/core/di/service_locator.dart';
import 'package:marketii/core/routing/app_router.dart';
import 'package:marketii/core/theme/app_theme.dart';
import 'package:marketii/features/profile/presentation/view_model/theme_cubit/theme_cubit.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();
  runApp(const Marketi());
}

class Marketi extends StatelessWidget {
  const Marketi({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => serviceLocator<ThemeCubit>(),

      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp.router(
            title: 'Marketi',
            routerConfig: AppRouter.router,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.appLightTheme,
            darkTheme: AppTheme.appDarkTheme,
            themeMode: themeMode,
          );
        },
      ),
    );
  }
}
