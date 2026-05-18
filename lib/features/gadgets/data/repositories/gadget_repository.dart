import 'package:dio/dio.dart';
import 'package:projecttwo/features/gadgets/data/datasources/gadget_remote_datasource.dart';
import 'package:projecttwo/features/gadgets/data/models/gadget.dart';

class GadgetRepository {
  final GadgetRemoteDataSource dataSource;

  GadgetRepository(this.dataSource);

  Future<List<Gadget>> getGadgets() async {
    try {
      return await dataSource.getGadgets();
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  Future<Gadget> getGadget(String id) async {
    try {
      return await dataSource.getGadget(id);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  Future<Gadget> createGadget(Gadget gadget) async {
    try {
      return await dataSource.createGadget(gadget);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  Future<Gadget> updateGadget(String id, Gadget gadget) async {
    try {
      return await dataSource.updateGadget(id, gadget);
    } on DioException catch (e) {
      throw Exception(_handleDioError(e));
    }
  }

  Future<void> deleteGadget(String id) async {
    try {
      await dataSource.deleteGadget(id);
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