import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartManager extends ChangeNotifier {
  final List<CartItem> _items = [];
  double discountPercentage = 0.0;

  List<CartItem> get items => _items;
  
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  
  double get subtotal => _items.fold(0.0, (sum, item) => sum + item.subtotal);
  
  double get totalTax => _items.fold(0.0, (sum, item) => sum + item.taxAmount);
  
  double get discountAmount => subtotal * (discountPercentage / 100);
  
  double get finalTotal => subtotal + totalTax - discountAmount;

  void addItem(Product product) {
    final existingIndex = _items.indexWhere((item) => item.product.id == product.id);
    
    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
    notifyListeners();
  }

  void removeItem(int productId) {
    _items.removeWhere((item) => item.product.id == productId);
    notifyListeners();
  }

  void updateQuantity(int productId, int quantity) {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].quantity = quantity;
      }
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    discountPercentage = 0.0;
    notifyListeners();
  }

  void setDiscount(double percentage) {
    discountPercentage = percentage;
    notifyListeners();
  }
}