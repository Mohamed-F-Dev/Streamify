import 'package:dio/dio.dart';
import 'package:nova_flix/core/api/api_constant.dart';
import 'package:nova_flix/core/api/api_consumer.dart';
import 'package:nova_flix/core/errors/server_excption.dart';

class DioConsumer extends ApiConsumer {
  final Dio dio;
  DioConsumer(this.dio) {
    dio.options.baseUrl = ApiConstant.baseUrl;
    dio.interceptors.add(
      LogInterceptor(error: true, request: true, responseHeader: true),
    );
    dio.options.connectTimeout = const Duration(seconds: 25);
  }
  @override
  Future get(
    final String path, {
    final Map<String, dynamic>? queryParameters,
    final Options? options,
  }) async {
    try {
      return await dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
      );
    } on DioException catch (e) {
      handelDioException(e);
    }
  }
}
