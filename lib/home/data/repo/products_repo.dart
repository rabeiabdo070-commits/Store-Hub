import '../../../core/network/api_client.dart';
import '../model/product_model.dart';

class ProductsRepo {
  final ApiClient apiClient;

  ProductsRepo(this.apiClient);

  Future<List<ProductModel>> getProducts() async {
    final products = await apiClient.getProducts();

    return products.map((product) => ProductModel.fromJson(product)).toList();
  }
}
