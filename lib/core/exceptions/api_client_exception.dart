import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  final String? errorCode;

  ApiException({required this.message, this.statusCode, this.errorCode});

  @override
  String toString() => message;

  // Convert DioException into ApiException
  factory ApiException.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return ApiException(
          message: 'Connection timeout. Please try again.',
          errorCode: 'CONNECTION_TIMEOUT',
        );

      case DioExceptionType.sendTimeout:
        return ApiException(
          message: 'Request timeout. Please try again.',
          errorCode: 'SEND_TIMEOUT',
        );

      case DioExceptionType.receiveTimeout:
        return ApiException(
          message: 'Server response timeout. Please try again.',
          errorCode: 'RECEIVE_TIMEOUT',
        );

      case DioExceptionType.transformTimeout:
        return ApiException(
          message: 'Response transformation timeout.',
          errorCode: 'TRANSFORM_TIMEOUT',
        );

      case DioExceptionType.connectionError:
        return ApiException(
          message: 'No internet connection. Please check your network.',
          errorCode: 'CONNECTION_ERROR',
        );

      case DioExceptionType.badCertificate:
        return ApiException(
          message: 'Secure connection failed.',
          errorCode: 'BAD_CERTIFICATE',
        );

      case DioExceptionType.cancel:
        return ApiException(
          message: 'Request was cancelled.',
          errorCode: 'REQUEST_CANCELLED',
        );

      case DioExceptionType.badResponse:
        return _handleResponseError(error);

      case DioExceptionType.unknown:
        return ApiException(
          message: 'Something went wrong. Please try again.',
          errorCode: 'UNKNOWN_ERROR',
        );
    }
  }

  // Handle HTTP response errors
  static ApiException _handleResponseError(DioException error) {
    final statusCode = error.response?.statusCode;
    final responseData = error.response?.data;

    String? serverMessage;

    if (responseData is Map<String, dynamic>) {
      serverMessage =
          responseData['message']?.toString() ??
          responseData['error']?.toString();
    }

    switch (statusCode) {
      case 400:
        return ApiException(
          message: serverMessage ?? 'Bad request.',
          statusCode: statusCode,
          errorCode: 'BAD_REQUEST',
        );

      case 401:
        return ApiException(
          message: serverMessage ?? 'Unauthorized. Please login again.',
          statusCode: statusCode,
          errorCode: 'UNAUTHORIZED',
        );

      case 403:
        return ApiException(
          message: serverMessage ?? 'You do not have permission.',
          statusCode: statusCode,
          errorCode: 'FORBIDDEN',
        );

      case 404:
        return ApiException(
          message: serverMessage ?? 'Requested resource not found.',
          statusCode: statusCode,
          errorCode: 'NOT_FOUND',
        );

      case 422:
        return ApiException(
          message: serverMessage ?? 'Validation failed.',
          statusCode: statusCode,
          errorCode: 'VALIDATION_ERROR',
        );

      case 429:
        return ApiException(
          message: serverMessage ?? 'Too many requests. Try again later.',
          statusCode: statusCode,
          errorCode: 'TOO_MANY_REQUESTS',
        );

      case 500:
        return ApiException(
          message: serverMessage ?? 'Internal server error.',
          statusCode: statusCode,
          errorCode: 'INTERNAL_SERVER_ERROR',
        );

      case 502:
      case 503:
      case 504:
        return ApiException(
          message: serverMessage ?? 'Server is temporarily unavailable.',
          statusCode: statusCode,
          errorCode: 'SERVER_UNAVAILABLE',
        );

      default:
        return ApiException(
          message: serverMessage ?? 'Unexpected server error.',
          statusCode: statusCode,
          errorCode: 'HTTP_ERROR',
        );
    }
  }
}
