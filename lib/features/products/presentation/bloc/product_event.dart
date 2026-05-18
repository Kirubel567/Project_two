import 'package:projecttwo/features/products/data/models/product.dart';

abstract class ProductEvent {}

/// READ ALL
class LoadProducts extends ProductEvent {}

/// READ SINGLE
class LoadProduct extends ProductEvent {
  final int id;
  LoadProduct(this.id);
}

/// CREATE
class CreateProduct extends ProductEvent {
  final Product product;
  CreateProduct(this.product);
}

/// UPDATE
class UpdateProduct extends ProductEvent {
  final int id;
  final Product product;
  UpdateProduct(this.id, this.product);
}

/// DELETE
class DeleteProduct extends ProductEvent {
  final int id;
  DeleteProduct(this.id);
}