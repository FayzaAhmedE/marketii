import 'package:dartz/dartz.dart';
import 'package:marketii/core/errors/failure.dart';
import 'package:marketii/features/auth/data/models/auth_response/auth_response.dart';
import 'package:marketii/features/auth/data/models/login_request_model.dart';
import 'package:marketii/features/auth/data/models/signup_request_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> signUp(SignupRequestModel model);

  Future<Either<Failure, AuthResponse>> login(LoginRequestModel model);
}
