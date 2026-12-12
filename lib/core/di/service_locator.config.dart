// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:marketii/core/di/register_module.dart' as _i289;
import 'package:marketii/core/networking/dio_client.dart' as _i156;
import 'package:marketii/features/auth/data/repos/auth_repository.dart'
    as _i556;
import 'package:marketii/features/auth/data/repos/auth_repository_impl.dart'
    as _i324;
import 'package:marketii/features/auth/presentation/view_model/login_cubit/login_cubit_cubit.dart'
    as _i253;
import 'package:marketii/features/auth/presentation/view_model/signup_cubit/sign_up_cubit_cubit.dart'
    as _i53;
import 'package:marketii/features/on_boarding/data/repos/onboarding_repo.dart'
    as _i754;
import 'package:marketii/features/on_boarding/data/repos/onboarding_repo_imps.dart'
    as _i24;
import 'package:marketii/features/profile/presentation/view_model/theme_cubit/theme_cubit.dart'
    as _i830;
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
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i830.ThemeCubit>(() => _i830.ThemeCubit());
    gh.lazySingleton<_i156.DioClient>(() => _i156.DioClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i754.OnboardingRepo>(
      () => _i24.OnboardingRepoImps(preference: gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i556.AuthRepository>(
      () => _i324.AuthRepositoryImpl(gh<_i156.DioClient>()),
    );
    gh.factory<_i253.LoginCubit>(
      () => _i253.LoginCubit(gh<_i556.AuthRepository>()),
    );
    gh.factory<_i53.SignUpCubit>(
      () => _i53.SignUpCubit(gh<_i556.AuthRepository>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i289.RegisterModule {}
