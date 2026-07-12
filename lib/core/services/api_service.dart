import 'package:dio/dio.dart';

class ApiService {
  final String _apiKey = "AIzaSyCDhebANNS-jlvsKP7WK5RGGbgT4xKCgnQ";
  final String _baseUrl = "https://www.googleapis.com/books/v1";
  final Dio _dio;

  ApiService(this._dio);

  Map<String, dynamic> _addApiKey(Map<String, dynamic>? queryParameters) {
    if (queryParameters == null) {
      return {"key": _apiKey};
    }
    queryParameters["key"] = _apiKey;
    return queryParameters;
  }

  Future<Map<String, dynamic>> get({
    required String endpoints,
    Map<String, dynamic>? queryParameters,
  }) async {
    final response = await _dio.get(
      "$_baseUrl/$endpoints",
      queryParameters: _addApiKey(queryParameters),
    );
    return response.data;
  }
}
