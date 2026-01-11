import 'package:flowerstore/helper/api.dart';
import 'package:flowerstore/models/product_model.dart';

class GetPeoductsByCategoryName {
  Future<List<ProductModel>> getProductsByCategoryName({
    required String categoryName,
  }) async {
    List<dynamic> data = await Api().get(
      url: "https://fakestoreapi.com/products/category/$categoryName",
    );

    List<ProductModel> productList = [];
    for (int i = 0; i < data.length; i++) {
      productList.add(ProductModel.fromJson(data[i]));
    }
    return productList;
  }
}
