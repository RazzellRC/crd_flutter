import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/cart.dart';

class CartApiService {
  static const String baseUrl = 'https://fakestoreapi.com';

  Future<List<Cart>> getCarts() async {
    final response = await http.get(Uri.parse('$baseUrl/carts'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Cart.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load carts');
    }
  }
}

