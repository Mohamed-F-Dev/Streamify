import 'package:dio/dio.dart';

abstract class ApiConsumer {
  Future get(
    final String path, {
    final Map<String, dynamic>? queryParameters,
    final Options? options,
  });
}
