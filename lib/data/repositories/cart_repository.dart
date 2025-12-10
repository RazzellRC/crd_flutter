import '../models/cart.dart';
import '../services/cart_api_service.dart';

class CartRepository {
  final CartApiService _apiService = CartApiService();

  Future<List<Cart>> getCarts() => _apiService.getCarts();
}

