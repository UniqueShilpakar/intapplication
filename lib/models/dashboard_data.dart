import 'package:flutter/material.dart';

class StatsData {
  final String title;
  final String value;
  final String percentage;
  final Color backgroundColor;

  StatsData({
    required this.title,
    required this.value,
    required this.percentage,
    required this.backgroundColor,
  });
}

class ProductData {
  final String name;
  final String sku;
  final String price;
  final String quantity;
  final String originalPrice;
  final String imageUrl;

  ProductData({
    required this.name,
    required this.sku,
    required this.price,
    required this.quantity,
    required this.originalPrice,
    required this.imageUrl,
    required String Quantity,
  });
}
