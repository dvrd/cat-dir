import 'package:dio/dio.dart';

class DioClient {
  static const String _baseUrl = 'https://api.thecatapi.com/v1';
  static const Duration _connectTimeout = Duration(seconds: 10);
  static const Duration _receiveTimeout = Duration(seconds: 15);

  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        connectTimeout: _connectTimeout,
        receiveTimeout: _receiveTimeout,
        headers: {
          'Content-Type': 'application/json',
          'x-api-key': const String.fromEnvironment('CAT_API_KEY'),
        },
      ),
    );
    _addInterceptors();
  }

  void _addInterceptors() {
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: false,
        requestBody: false,
        responseHeader: false,
        responseBody: false,
        error: true,
      ),
    );
  }
}
