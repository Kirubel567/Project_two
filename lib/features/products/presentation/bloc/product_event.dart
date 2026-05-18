import 'package:projecttwo/features/products/data/models/product.dart';

abstract class ProductEvent {}

class LoadProducts extends ProductEvent {}

class LoadProduct extends ProductEvent {
  final int id;
  LoadProduct(this.id);
}

class CreateProduct extends ProductEvent {
  final Product product;
  CreateProduct(this.product);
}

class UpdateProduct extends ProductEvent {
  final int id;
  final Product product;
  UpdateProduct(this.id, this.product);
}

class DeleteProduct extends ProductEvent {
  final int id;
  DeleteProduct(this.id);
}