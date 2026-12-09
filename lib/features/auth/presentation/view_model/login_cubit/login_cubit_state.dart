part of 'login_cubit_cubit.dart';

sealed class LoginCubitState {}

final class LoginCubitInitial extends LoginCubitState {}

final class LoginCubitLoading extends LoginCubitState {}

final class LoginCubitSuccess extends LoginCubitState {
  final AuthResponse authResponse;

  LoginCubitSuccess({required this.authResponse});
}

final class LoginCubitFailure extends LoginCubitState {
  final String errMsg;

  LoginCubitFailure({required this.errMsg});
}
