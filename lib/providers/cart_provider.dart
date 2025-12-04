import 'package:flutter/material.dart';
import '../models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final List<ProductModel> _items = [];

  List<ProductModel> get items => _items;

  void addItem(ProductModel item) {
    _items.add(item);
    notifyListeners();
  }

  void removeItem(ProductModel item) {
    _items.remove(item);
    notifyListeners();
  }

  int get totalPrice =>
      _items.fold(0, (sum, item) => sum + item.price);

  int get count => _items.length;
}
