
import 'package:flutter/material.dart';

class Product {
  final int id;
  final String name;
  final double price;
  final IconData icon;
  final String category;
  final Color color;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.icon,
    required this.category,
    required this.color,
  });
}

final List<Product> sampleProducts = [
  Product(id: 1, name: 'Laptop', price: 65000, icon: Icons.laptop_mac, category: 'Electronics', color: Colors.blue),
  Product(id: 2, name: 'Smartphone', price: 25000, icon: Icons.smartphone, category: 'Electronics', color: Colors.indigo),
  Product(id: 3, name: 'Headphone', price: 2500, icon: Icons.headphones, category: 'Electronics', color: Colors.purple),
  Product(id: 4, name: 'Watch', price: 1800, icon: Icons.watch, category: 'Fashion', color: Colors.orange),
  Product(id: 5, name: 'Shoes', price: 3200, icon: Icons.shopping_bag, category: 'Fashion', color: Colors.green),
  Product(id: 6, name: 'Backpack', price: 1200, icon: Icons.backpack, category: 'Fashion', color: Colors.teal),
  Product(id: 7, name: 'Camera', price: 15000, icon: Icons.camera_alt, category: 'Electronics', color: Colors.red),
  Product(id: 8, name: 'Sunglasses', price: 900, icon: Icons.wb_sunny, category: 'Fashion', color: Colors.brown),
];