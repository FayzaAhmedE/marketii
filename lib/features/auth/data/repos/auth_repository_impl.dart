import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:marketii/core/constants/api_constants.dart';
import 'package:marketii/core/errors/failure.dart';
import 'package:marketii/core/networking/dio_client.dart';
import 'package:marketii/features/auth/data/models/auth_response/auth_response.dart';
import 'package:marketii/features/auth/data/models/login_request_model.dart';
import 'package:marketii/features/auth/data/models/signup_request_model.dart';
import 'package:marketii/features/auth/data/repos/auth_repository.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final DioClient dioClient;

  const AuthRepositoryImpl(this.dioClient);
  @override
  Future<Either<Failure, AuthResponse>> login(LoginRequestModel model) async {
    try {
      final response = await dioClient.postData(
        endPoint: ApiConstants.loginEndpoint,
        data: model.toJson(),
      );
      final Map<String, dynamic> responseData =
          response.data is Map<String, dynamic>
          ? response.data as Map<String, dynamic>
          : <String, dynamic>{};

      return right(AuthResponse.fromMap(responseData));
    } on Exception catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> signUp(SignupRequestModel model) async {
    try {
      final response = await dioClient.postData(
        endPoint: ApiConstants.signUpEndpoint,
        data: model.toJson(),
      );
      final message = response.data is Map<String, dynamic>
          ? (response.data['message'] as String? ??
                'Account created successfully')
          : 'Account created successfully';

      return right(message);
    } on Exception catch (e) {
      if (e is DioException) {
        return left(ServerFailure.fromDioException(e));
      }
      return left(ServerFailure(e.toString()));
    } catch (e) {
      return left(ServerFailure(e.toString()));
    }
  }
}
