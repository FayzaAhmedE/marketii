import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:marketii/features/auth/data/models/signup_request_model.dart';
import 'package:marketii/features/auth/data/repos/auth_repository.dart';

part 'sign_up_cubit_state.dart';

@injectable
class SignUpCubit extends Cubit<SignUpCubitState> {
  SignUpCubit(this.authRepository) : super(SignUpCubitInitial());
  AuthRepository authRepository;

  Future<void> signUp(SignupRequestModel model) async {
    emit(SignUpCubitLoading());

    var result = await authRepository.signUp(model);
    result.fold(
      (failure) {
        emit(SignUpCubitFailure(errMsg: failure.errMsg));
      },
      (model) {
        emit(SignUpCubitSuccess());
      },
    );
  }
}
