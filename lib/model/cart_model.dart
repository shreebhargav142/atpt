import 'package:flutter/cupertino.dart';

class CartModel {
  final String name;
  final String subtitle;
  final String priceText;
  final String imagePath;
  final String? discountText;
  final IconData? iconData;

  CartModel({
    required this.iconData,
    required this.name,
    required this.subtitle,
    required this.priceText,
    required this.imagePath,
    this.discountText,
  });
}