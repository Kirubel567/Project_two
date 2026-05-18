import 'package:dio/dio.dart';
import 'package:projecttwo/features/products/data/datasources/product_remote_datasource.dart';
import 'package:projecttwo/features/products/data/models/product.dart';

class ProductRepository {
  final ProductRemoteDataSource dataSource;

  ProductRepository(this.dataSource);

  Future<List<Product>> getProducts() async {
    try {
      return await dataSource.getProducts();
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  Future<Product> getProduct(int id) async {
    try {
      return await dataSource.getProduct(id);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  Future<Product> createProduct(Product product) async {
    try {
      return await dataSource.createProduct(product);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  Future<Product> updateProduct(int id, Product product) async {
    try {
      return await dataSource.updateProduct(id, product);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      await dataSource.deleteProduct(id);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  String _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Request timed out. Check your connection.';
      case DioExceptionType.badResponse:
        return 'Server error: ${e.response?.statusCode}';
      case DioExceptionType.connectionError:
        return 'No internet connection.';
      default:
        return e.message ?? 'An unexpected error occurred.';
    }
  }
}