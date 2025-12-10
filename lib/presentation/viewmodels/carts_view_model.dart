import 'package:flutter/foundation.dart';
import '../../data/models/cart.dart';
import '../../data/repositories/cart_repository.dart';

class CartsViewModel extends ChangeNotifier {
  final CartRepository _repository = CartRepository();

  List<Cart> _carts = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Cart> get carts => _carts;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadCarts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _carts = await _repository.getCarts();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      _carts = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

