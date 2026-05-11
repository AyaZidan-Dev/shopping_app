import 'package:shopping_app/config/api_service/api_service.dart';
import 'package:shopping_app/config/api_service/endpoint.dart';
import 'package:shopping_app/core/features/home/data_model.dart';

class ProductDetailsRepo {
  final ApiService api = ApiService();

  Future<ProductModel> getProductByID(int id) async {
    try {
      final response = await api.getData("${Endpoint.products}/$id");
      return ProductModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}