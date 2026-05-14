import 'package:flutter/material.dart';

import '../model/Category_Model.dart';
import '../model/Product_Model.dart';

class DummyData {
  static List<CategoryModel> categories = [
    CategoryModel(id: "1", name: "Fruits", icon: Icons.apple),
    CategoryModel(id: "2", name: "Vegetables", icon: Icons.eco),
    CategoryModel(id: "3", name: "Dairy", icon: Icons.egg),
    CategoryModel(id: "4", name: "Drinks", icon: Icons.local_drink),
    CategoryModel(id: "5", name: "Grocery", icon: Icons.shopping_bag),
  ];

  static List<ProductModel> products = [
    ProductModel(
      id: "1",
      name: "Apples",
      image:
          "assets/images/360_F_354141949_91l3GhnyQBzN7p0kVBylIlLCOVqY3g82.jpg",
      price: 250,
      category: "Fruits",
      description: "Fresh red apples from farm",
    ),
    ProductModel(
      id: "2",
      name: "Cauliflower",
      image: "assets/images/1371d175b0136649917d6e1c210ed69a.png",
      price: 180,
      category: "Vegetables",
      description: "Fresh cauliflower",
    ),
    ProductModel(
      id: "3",
      name: "Coca Cola",
      image: "assets/images/46009_main.jpg",
      price: 120,
      category: "Drinks",
      description: "Cold refreshing drink",
    ),
    ProductModel(
      id: "4",
      name: "Milk Pak Cream",
      image: "assets/images/8961008212975sa.png",
      price: 320,
      category: "Dairy",
      description: "Fresh milk cream pack",
    ),
    ProductModel(
      id: "5",
      name: "Banana",
      image: "assets/images/banana.jpg",
      price: 150,
      category: "Fruits",
      description: "Sweet bananas",
    ),
    ProductModel(
      id: "6",
      name: "Bhindi",
      image: "assets/images/bhindi.jpeg",
      price: 90,
      category: "Vegetables",
      description: "Fresh okra",
    ),
    ProductModel(
      id: "7",
      name: "Eggs",
      image: "assets/images/eggs.jpg",
      price: 300,
      category: "Dairy",
      description: "Farm fresh eggs",
    ),
    ProductModel(
      id: "8",
      name: "Milk Pack",
      image: "assets/images/grocerapp-olpers-milk-1x12-pc-5e6cf42865030.png",
      price: 280,
      category: "Dairy",
      description: "Pure milk pack",
    ),
    ProductModel(
      id: "9",
      name: "Garlic",
      image: "assets/images/images (1).jpg",
      price: 200,
      category: "Vegetables",
      description: "Fresh garlic",
    ),
    ProductModel(
      id: "10",
      name: "Onion",
      image: "assets/images/images (2).jpg",
      price: 100,
      category: "Vegetables",
      description: "Fresh onions",
    ),
    ProductModel(
      id: "11",
      name: "Cooking Oil",
      image: "assets/images/images (3).jpg",
      price: 500,
      category: "Grocery",
      description: "Pure cooking oil",
    ),
    ProductModel(
      id: "12",
      name: "Tomato",
      image: "assets/images/Tomato.jpg",
      price: 80,
      category: "Vegetables",
      description: "Fresh tomatoes",
    ),
  ];
}
