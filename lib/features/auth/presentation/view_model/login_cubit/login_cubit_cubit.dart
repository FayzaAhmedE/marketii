import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:marketii/features/auth/data/models/auth_response/auth_response.dart';
import 'package:marketii/features/auth/data/models/login_request_model.dart';
import 'package:marketii/features/auth/data/repos/auth_repository.dart';

part 'login_cubit_state.dart';

@injectable
class LoginCubit extends Cubit<LoginCubitState> {
  LoginCubit(this.authRepository) : super(LoginCubitInitial());
  AuthRepository authRepository;

  Future<void> login(LoginRequestModel model) async {
    emit(LoginCubitLoading());

    var result = await authRepository.login(model);
    result.fold(
      (failure) {
        emit(LoginCubitFailure(errMsg: failure.errMsg));
      },
      (model) {
        emit(LoginCubitSuccess(authResponse: model));
      },
    );
  }
}
