import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class CartItem {
  final int productId;
  final int quantity;
  final double price;
  final double taxRate;

  CartItem({
    required this.productId,
    required this.quantity,
    required this.price,
    required this.taxRate,
  });

  Map<String, dynamic> toJson() {
    return {
      'product_id': productId,
      'quantity': quantity,
      'price': price,
      'tax_rate': taxRate,
    };
  }
}

class ApiService {
  static const String _baseUrl = 'http://10.0.2.2:8000';

  Future<List<Product>> fetchProducts() async {
    final response = await http.get(Uri.parse('$_baseUrl/products/'));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Product.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load products from your Python backend!');
    }
  }

  Future<Map<String, dynamic>> calculateCart(List<CartItem> items, double discountPercentage) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/cart/calculate'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'items': items.map((item) => item.toJson()).toList(),
        'discount_percentage': discountPercentage,
      }),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to calculate cart total');
    }
  }
}
