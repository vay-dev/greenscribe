import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio();

  static const String baseUrl = 'http://localhost:8000/api';

  ApiService() {
    dio.options.baseUrl = baseUrl;
    dio.options.connectTimeout = Duration(seconds: 10);
    dio.options.receiveTimeout = Duration(seconds: 10);
    dio.options.headers = {'Content-Type': 'application/json'};
  }
}
