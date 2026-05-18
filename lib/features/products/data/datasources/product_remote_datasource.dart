import 'package:dio/dio.dart';
import 'package:projecttwo/core/constants/api_constants.dart';
import 'package:projecttwo/features/products/data/models/product.dart';

class ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSource(this.dio);

  /// GET ALL — mirrors lecture slide 53
  Future<List<Product>> getProducts() async {
    final response = await dio.get(ApiConstants.products);
    final data = response.data as List;
    return data.map((e) => Product.fromJson(e)).toList();
  }

  /// GET SINGLE — mirrors lecture slide 53
  Future<Product> getProduct(int id) async {
    final response =
        await dio.get('${ApiConstants.products}/$id');
    return Product.fromJson(response.data);
  }

  /// CREATE — mirrors lecture slide 54
  Future<Product> createProduct(Product product) async {
    final response = await dio.post(
      ApiConstants.products,
      data: product.toJson(),
    );
    return Product.fromJson(response.data);
  }

  /// UPDATE — mirrors lecture slide 55
  Future<Product> updateProduct(int id, Product product) async {
    final response = await dio.put(
      '${ApiConstants.products}/$id',
      data: product.toJson(),
    );
    return Product.fromJson(response.data);
  }

  /// DELETE — mirrors lecture slide 57
  Future<void> deleteProduct(int id) async {
    await dio.delete('${ApiConstants.products}/$id');
  }
}