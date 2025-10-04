import 'package:flutter/material.dart';

class CategoryCardConfig {
  final String? imagePath;
  final IconData? iconData;

  const CategoryCardConfig({this.imagePath, this.iconData})
      : assert(imagePath != null || iconData != null, 'Either imagePath or iconData must be provided.'),
        assert(!(imagePath != null && iconData != null), 'Cannot provide both imagePath and iconData.');
}