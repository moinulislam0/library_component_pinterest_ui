import 'package:flutter/foundation.dart';

class BookListItemConfig {
  final String title;
  final String author;
  final double progress; // 0.0 to 1.0
  final String imageAssetPath;
  final VoidCallback? onMorePressed;

  const BookListItemConfig({
    required this.title,
    required this.author,
    required this.progress,
    required this.imageAssetPath,
    this.onMorePressed,
  });
}