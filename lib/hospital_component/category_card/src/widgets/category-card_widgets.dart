import 'package:flutter/material.dart';

import '../models/category_card_config.dart';
import '../models/category_card_theme.dart';

class CategoryCardWidget extends StatelessWidget {
  final CategoryCardConfig config;
  final CategoryCardTheme theme;

  const CategoryCardWidget({
    Key? key,
    required this.config,
    required this.theme,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: theme.cardSize,
      height: theme.cardSize,
      decoration: BoxDecoration(
        color: theme.backgroundColor,
        borderRadius: BorderRadius.circular(theme.borderRadius),
      ),
      child: Center(child: _buildAsset()),
    );
  }

  Widget _buildAsset() {
    if (config.imagePath != null) {
      return Image.asset(
        config.imagePath!,
        color: theme.assetColor,
        width: theme.assetSize,
      );
    } else {
      return Icon(
        config.iconData!,
        color: theme.assetColor,
        size: theme.assetSize,
      );
    }
  }
}
