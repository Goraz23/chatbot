import 'package:dio/dio.dart';

class ApiClient {
  final Dio _dio;

  ApiClient({required String baseUrl})
      : _dio = Dio(BaseOptions(baseUrl: baseUrl));

  Dio get client => _dio;
}

// Cambia la URL según el entorno (emulador / físico / web)
final apiClient = ApiClient(baseUrl: 'http://10.0.2.2:8000');
