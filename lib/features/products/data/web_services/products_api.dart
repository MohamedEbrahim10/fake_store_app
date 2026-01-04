import '../../../../core/network/dio_helper.dart';

class ProductsApi {
  Future<List<dynamic>> getProducts() async {
    final response = await DioHelper.getData(url: 'products');
    return response.data;
  }
}
