import 'package:flutter/material.dart';

class CartItem {
  final String id;
  final String bagId;
  final String name;
  final double price;
  final String imageUrl;
  int quantity;

  CartItem({
    required this.id,
    required this.bagId,
    required this.name,
    required this.price,
    required this.imageUrl,
    this.quantity = 1,
  });
}

class CartProvider with ChangeNotifier {
  Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => {..._items};

  int get itemCount => _items.length;

  double get totalAmount {
    var total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.price * cartItem.quantity;
    });
    return total;
  }

  void addItem(String bagId, String name, double price, String imageUrl) {
    if (_items.containsKey(bagId)) {
      // Update quantity
      _items.update(
        bagId,
        (existingItem) => CartItem(
          id: existingItem.id,
          bagId: existingItem.bagId,
          name: existingItem.name,
          price: existingItem.price,
          imageUrl: existingItem.imageUrl,
          quantity: existingItem.quantity + 1,
        ),
      );
    } else {
      // Add new item
      _items.putIfAbsent(
        bagId,
        () => CartItem(
          id: DateTime.now().toString(),
          bagId: bagId,
          name: name,
          price: price,
          imageUrl: imageUrl,
        ),
      );
    }
    notifyListeners();
  }

  void removeItem(String bagId) {
    _items.remove(bagId);
    notifyListeners();
  }

  void removeSingleItem(String bagId) {
    if (!_items.containsKey(bagId)) {
      return;
    }
    if (_items[bagId]!.quantity > 1) {
      _items.update(
        bagId,
        (existingItem) => CartItem(
          id: existingItem.id,
          bagId: existingItem.bagId,
          name: existingItem.name,
          price: existingItem.price,
          imageUrl: existingItem.imageUrl,
          quantity: existingItem.quantity - 1,
        ),
      );
    } else {
      _items.remove(bagId);
    }
    notifyListeners();
  }

  void clear() {
    _items = {};
    notifyListeners();
  }
}
