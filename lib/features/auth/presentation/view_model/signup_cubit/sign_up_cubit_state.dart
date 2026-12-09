part of 'sign_up_cubit_cubit.dart';

sealed class SignUpCubitState {}

final class SignUpCubitInitial extends SignUpCubitState {}

final class SignUpCubitLoading extends SignUpCubitState {}

final class SignUpCubitSuccess extends SignUpCubitState {}

final class SignUpCubitFailure extends SignUpCubitState {
  final String errMsg;

  SignUpCubitFailure({required this.errMsg});
}
