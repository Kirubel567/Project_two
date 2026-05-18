import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:projecttwo/features/products/data/repositories/product_repository.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository repository;

  List _cachedProducts = [];

  ProductBloc(this.repository) : super(ProductInitial()) {

    on<LoadProducts>((event, emit) async {
      emit(ProductLoading());
      try {
        final products = await repository.getProducts();
        _cachedProducts = List.from(products);
        emit(ProductsLoaded(products));
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });

    on<LoadProduct>((event, emit) async {
      emit(ProductLoading());
      try {
        final product = await repository.getProduct(event.id);
        emit(ProductDetailLoaded(product));
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });

    on<CreateProduct>((event, emit) async {
      emit(ProductLoading());
      try {
        final created = await repository.createProduct(event.product);
        emit(ProductOperationSuccess('Product added successfully!'));
        final updated = [..._cachedProducts, created];
        _cachedProducts = List.from(updated);
        emit(ProductsLoaded(List.from(updated)));
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });

    on<UpdateProduct>((event, emit) async {
      emit(ProductLoading());
      try {
        final updated =
            await repository.updateProduct(event.id, event.product);
        emit(ProductOperationSuccess('Product updated successfully!'));
        emit(ProductDetailLoaded(updated));
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });

    on<DeleteProduct>((event, emit) async {
      emit(ProductLoading());
      try {
        await repository.deleteProduct(event.id);
        emit(ProductOperationSuccess('Product deleted.'));
        final updated = _cachedProducts
            .where((p) => p.id != event.id)
            .toList();
        _cachedProducts = List.from(updated);
        emit(ProductsLoaded(List.from(updated)));
      } catch (e) {
        emit(ProductError(e.toString()));
      }
    });
  }
}