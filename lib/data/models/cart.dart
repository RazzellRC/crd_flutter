class Cart {
  final int id;
  final int userId;
  final String? date;
  final List<CartProduct> products;

  Cart({
    required this.id,
    required this.userId,
    this.date,
    required this.products,
  });

  factory Cart.fromJson(Map<String, dynamic> json) {
    return Cart(
      id: json['id'] as int,
      userId: json['userId'] as int,
      date: json['date'] as String?,
      products: (json['products'] as List<dynamic>?)
              ?.map((e) => CartProduct.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  int get totalProducts => products.length;
}

class CartProduct {
  final int productId;
  final int quantity;

  CartProduct({
    required this.productId,
    required this.quantity,
  });

  factory CartProduct.fromJson(Map<String, dynamic> json) {
    return CartProduct(
      productId: json['productId'] as int,
      quantity: json['quantity'] as int,
    );
  }
}

