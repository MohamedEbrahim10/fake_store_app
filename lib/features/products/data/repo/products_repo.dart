import '../model/product_model.dart';
import '../web_services/products_api.dart';

class ProductsRepo {
  final ProductsApi productsApi;

  ProductsRepo(this.productsApi);

  Future<List<ProductModel>> getProducts() async {
    final data = await productsApi.getProducts();
    return data.map((e) => ProductModel.fromJson(e)).toList();
  }
}
