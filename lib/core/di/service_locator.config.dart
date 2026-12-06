// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:marketii/core/di/register_module.dart' as _i289;
import 'package:marketii/features/on_boarding/data/repos/onboarding_repo.dart'
    as _i754;
import 'package:marketii/features/on_boarding/data/repos/onboarding_repo_imps.dart'
    as _i24;
import 'package:marketii/features/splash/presentation/view_model/splash_view_model.dart'
    as _i240;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPreferences,
      preResolve: true,
    );
    gh.factory<_i240.SplashViewModel>(() => _i240.SplashViewModel());
    gh.lazySingleton<_i754.OnboardingRepo>(
      () => _i24.OnboardingRepoImps(preference: gh<_i460.SharedPreferences>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i289.RegisterModule {}
