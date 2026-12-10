import 'package:dio/dio.dart';

abstract class Failure {
  final String errMsg;

  const Failure(this.errMsg);
}

class ServerFailure extends Failure {
  const ServerFailure(super.errMsg);

  factory ServerFailure.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ServerFailure(
          'The connection took too long. Please check your internet and try again.',
        );
      case DioExceptionType.badCertificate:
        return const ServerFailure(
          'Unable to verify a secure connection. Please try again later.',
        );
      case DioExceptionType.cancel:
        return const ServerFailure('The request was cancelled.');
      case DioExceptionType.connectionError:
        return const ServerFailure(
          'No internet connection. Please check your network and try again.',
        );
      case DioExceptionType.transformTimeout:
        return const ServerFailure(
          'Processing the server response took too long. Please try again.',
        );
      case DioExceptionType.unknown:
        return const ServerFailure(
          'Something went wrong. Please check your connection and try again.',
        );
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dioException.response?.statusCode,
          dioException.response?.data,
        );
    }
  }

  factory ServerFailure.fromResponse(int? statusCode, dynamic response) {
    final backendMessage = _extractMessage(response);

    if (statusCode == 400) {
      return ServerFailure(
        backendMessage ?? 'Please check your details and try again.',
      );
    } else if (statusCode == 401) {
      return ServerFailure(
        backendMessage ?? 'Invalid email or password. Please try again.',
      );
    } else if (statusCode == 403) {
      return ServerFailure(
        backendMessage ?? 'You do not have permission to perform this action.',
      );
    } else if (statusCode == 404) {
      return ServerFailure(
        backendMessage ?? 'The requested resource could not be found.',
      );
    } else if (statusCode == 422) {
      return ServerFailure(
        backendMessage ?? 'Some of the information you entered is invalid.',
      );
    } else if (statusCode == 429) {
      return ServerFailure(
        backendMessage ?? 'Too many attempts. Please wait a moment and try again.',
      );
    } else if (statusCode != null && statusCode >= 500) {
      return const ServerFailure(
        'Our servers are having trouble right now. Please try again later.',
      );
    } else {
      return ServerFailure(
        backendMessage ?? 'Something went wrong. Please try again.',
      );
    }
  }

  static String? _extractMessage(dynamic response) {
    if (response is Map) {
      for (final key in ['message', 'error', 'detail', 'msg']) {
        final value = response[key];
        if (value is String && value.trim().isNotEmpty) {
          return value.trim();
        }
      }
    }
    return null;
  }
}