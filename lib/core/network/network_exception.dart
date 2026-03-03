import 'package:cat_directory_app/core/error/failures.dart';
import 'package:dio/dio.dart';

Failure dioExceptionToFailure(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionError:
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return const NetworkFailure();
    case DioExceptionType.badResponse:
      return ServerFailure(
        message: 'Server error: ${e.response?.statusCode}',
        statusCode: e.response?.statusCode,
      );
    default:
      return UnknownFailure(e.message ?? 'Unknown error');
  }
}
