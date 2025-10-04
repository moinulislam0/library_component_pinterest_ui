import 'package:flutter/material.dart';

class CategoryCardTheme {
  final Color backgroundColor;
  final Color assetColor;
  final double cardSize;
  final double assetSize;
  final double borderRadius;

  const CategoryCardTheme({
    required this.backgroundColor,
    required this.assetColor,
    this.cardSize = 85.0,
    this.assetSize = 40.0,
    this.borderRadius = 20.0,
  });
}