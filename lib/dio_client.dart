import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://fakestoreapi.com/products'
    ),
  );

  Future<List<dynamic>> fetchProducts() async {
    try {
      final response = await _dio.get('');
      return response.data;
    } catch (e) {
      print('Error: $e');
      return [];
    }
  }
}