import 'package:projecttwo/features/products/data/models/product.dart';

abstract class ProductState {}

/// Initial / idle
class ProductInitial extends ProductState {}

/// Loading any operation
class ProductLoading extends ProductState {}

/// List loaded successfully
class ProductsLoaded extends ProductState {
  final List<Product> products;
  ProductsLoaded(this.products);
}

/// Single product loaded
class ProductDetailLoaded extends ProductState {
  final Product product;
  ProductDetailLoaded(this.product);
}

/// Any mutating operation succeeded (create / update / delete)
class ProductOperationSuccess extends ProductState {
  final String message;
  ProductOperationSuccess(this.message);
}

/// Any operation failed
class ProductError extends ProductState {
  final String message;
  ProductError(this.message);
}