import 'package:dio/dio.dart';

class ServerException implements Exception {
  final String message;
  const ServerException({required this.message});
}

void handelDioException(final DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      throw const ServerException(
        message: "Connection timeout, please try again.",
      );
    case DioExceptionType.badCertificate:
      throw const ServerException(message: "Invalid SSL certificate..");

    case DioExceptionType.cancel:
      throw const ServerException(message: "Request was cancelled.");
    case DioExceptionType.connectionError:
      throw const ServerException(message: "No internet connection");
    case DioExceptionType.unknown:
      {
        throw const ServerException(message: "Unexpected error occurred ");
      }
    case DioExceptionType.badResponse:
      handelStatusCode(e.response?.statusCode);
  }
}

void handelStatusCode(final int? statusCode) {
  switch (statusCode) {
    case 400:
      throw const ServerException(
        message: "Bad request. Please check your data.",
      );

    case 401:
      throw const ServerException(
        message: "Unauthorized. Please log in again.",
      );

    case 403:
      throw const ServerException(
        message: "Access forbidden. You don't have permission.",
      );

    case 404:
      throw const ServerException(message: "Resource not found.");

    case 405:
      throw const ServerException(
        message: "Method not allowed on this endpoint.",
      );

    case 408:
      throw const ServerException(message: "Request timeout. Try again later.");

    case 409:
      throw const ServerException(
        message: "Conflict error. This data may already exist.",
      );

    case 415:
      throw const ServerException(message: "Unsupported media type.");

    case 422:
      throw const ServerException(message: "Invalid input data.");

    case 429:
      throw const ServerException(
        message: "Too many requests. Please wait and try again.",
      );

    case 500:
      throw const ServerException(
        message: "Internal server error. Please try later.",
      );

    case 502:
      throw const ServerException(
        message: "Bad gateway. Server is temporarily down.",
      );
    case 503:
      throw const ServerException(
        message: "Service unavailable. Try again later.",
      );

    case 504:
      throw const ServerException(
        message: "Server timeout. Please try again later.",
      );

    default:
      throw ServerException(message: statusCode.toString());
  }
}
