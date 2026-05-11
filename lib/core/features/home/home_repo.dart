import 'package:shopping_app/config/api_service/api_service.dart';
import 'package:shopping_app/config/api_service/endpoint.dart';
import 'package:shopping_app/core/features/home/data_model.dart';

class HomeRepo {
  final ApiService api = ApiService();

  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await api.getData(Endpoint.products);
      if (response.data != null) {
        final List jsonListData = response.data;
        return jsonListData.map((e) => ProductModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print("Error in HomeRepo: $e");
      return [];
    }
  }
}