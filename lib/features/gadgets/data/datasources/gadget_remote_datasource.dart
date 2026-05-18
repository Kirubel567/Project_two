import 'package:dio/dio.dart';
import 'package:projecttwo/core/constants/api_constants.dart';
import 'package:projecttwo/features/gadgets/data/models/gadget.dart';

class GadgetRemoteDataSource {
  final Dio dio;

  GadgetRemoteDataSource(this.dio);

  /// GET ALL — mirrors lecture slide 53
  Future<List<Gadget>> getGadgets() async {
    final response = await dio.get(ApiConstants.objects);
    final data = response.data as List;
    return data.map((e) => Gadget.fromJson(e)).toList();
  }

  /// GET SINGLE
  Future<Gadget> getGadget(String id) async {
    final response = await dio.get('${ApiConstants.objects}/$id');
    return Gadget.fromJson(response.data);
  }

  /// CREATE — mirrors lecture slide 54
  Future<Gadget> createGadget(Gadget gadget) async {
    final response = await dio.post(
      ApiConstants.objects,
      data: gadget.toJson(),
    );
    return Gadget.fromJson(response.data);
  }

  /// UPDATE — mirrors lecture slide 55
  Future<Gadget> updateGadget(String id, Gadget gadget) async {
    final response = await dio.put(
      '${ApiConstants.objects}/$id',
      data: gadget.toJson(),
    );
    return Gadget.fromJson(response.data);
  }

  /// DELETE — mirrors lecture slide 57
  Future<void> deleteGadget(String id) async {
    await dio.delete('${ApiConstants.objects}/$id');
  }
}