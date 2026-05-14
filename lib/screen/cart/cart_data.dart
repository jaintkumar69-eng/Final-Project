import 'package:firebase_project/model/Product_Model.dart';
import 'package:flutter/material.dart';

class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

class OrderModel {
  final List<CartItem> items;
  final String name;
  final String address;
  final String phone;
  final DateTime date;

  OrderModel({
    required this.items,
    required this.name,
    required this.address,
    required this.phone,
    required this.date,
  });
}

class CartData {
  static ValueNotifier<List<CartItem>> cartItems = ValueNotifier([]);

  static ValueNotifier<List<OrderModel>> orders = ValueNotifier([]);

  static void addToCart(ProductModel product) {
    final items = List<CartItem>.from(cartItems.value);

    int index = items.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      items[index].quantity++;
    } else {
      items.add(CartItem(product: product));
    }

    cartItems.value = items;
  }
}
