import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class DioClient {
  late Dio dio;
  DioClient(this.dio);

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
