import 'package:task_1/model/product_model.dart';

abstract class ProductRepo {
  Future<void> addProduct(ProductModel model);
  Future<void> editProduct(String id, ProductModel model);
  Future<void> deleteProduct(String id);
  Future<ProductModel> getProductByID(String id);
  Future<List<ProductModel>> getAllProduct();
  Future<List<ProductModel>> getProductByCategory(String categoryId);
}
