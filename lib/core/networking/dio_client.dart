import 'package:dio/dio.dart';
import 'package:marketii/core/constants/api_constants.dart';

class DioClient {
  late Dio dio;
  DioClient(this.dio);

  static void init() {
    Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {'Content-Type': 'application/json'},
      ),
    );
  }

  Future<Response> postData({
    required String endPoint,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? data,
  }) async {
    final res = await dio.post(
      endPoint,
      queryParameters: queryParameters,
      data: data,
    );
    return res;
  }

  Future<Response> getData({
    required String endpoint,
    Map<String, dynamic>? queryParameters,
  }) async {
    final res = await dio.get(endpoint, queryParameters: queryParameters);
    return res;
  }
}
