import '../models/product.dart';
import '../services/product_api_service.dart';

class ProductRepository {
  final ProductApiService _apiService = ProductApiService();

  Future<List<Product>> getProducts() => _apiService.getProducts();

  Future<Product> getProduct(int id) => _apiService.getProduct(id);

  Future<Product> createProduct(Product product) =>
      _apiService.createProduct(product);

  Future<Product> updateProduct(Product product) =>
      _apiService.updateProduct(product);

  Future<void> deleteProduct(int id) => _apiService.deleteProduct(id);
}

