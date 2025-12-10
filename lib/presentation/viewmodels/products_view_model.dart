import 'dart:math';
import 'package:flutter/foundation.dart';
import '../../data/models/product.dart';
import '../../data/repositories/product_repository.dart';

class ProductsViewModel extends ChangeNotifier {
  final ProductRepository _repository = ProductRepository();

  List<Product> _products = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  int _generateLocalId() {
    if (_products.isEmpty) return 1;
    final ids = _products.map((p) => p.id ?? 0).toList();
    final maxId = ids.reduce(max);
    return maxId + 1;
  }

  Future<void> loadProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _repository.getProducts();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      _products = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshProducts() async {
    await loadProducts();
  }

  Future<void> createProduct(Product product) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final created = await _repository.createProduct(product);
      final productToStore = created.id != null
          ? created
          : created.copyWith(id: _generateLocalId());
      _products = [..._products, productToStore];
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> updateProduct(Product product) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updated = await _repository.updateProduct(product);
      final targetId = updated.id ?? product.id ?? _generateLocalId();
      final updatedProduct = updated.copyWith(id: targetId);
      bool updatedExisting = false;
      _products = _products.map((p) {
        if (p.id == targetId) {
          updatedExisting = true;
          return updatedProduct;
        }
        return p;
      }).toList();
      if (!updatedExisting) {
        _products = [..._products, updatedProduct];
      }
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deleteProduct(Product product) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      if (product.id != null) {
        await _repository.deleteProduct(product.id!);
      }
      _products = _products.where((p) {
        if (product.id != null) {
          return p.id != product.id;
        }
        return p != product;
      }).toList();
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

