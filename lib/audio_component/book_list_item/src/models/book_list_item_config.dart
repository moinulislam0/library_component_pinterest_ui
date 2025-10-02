// file: book_list_item_config.dart

import 'package:flutter/material.dart'; // IconData এর জন্য import করুন

class BookListItemConfig {
  final String title;
  final String author;
  final double progress; // 0.0 to 1.0
  final String imageAssetPath;
  final IconData moreIcon; // এই লাইনটি যোগ করা হয়েছে
  final VoidCallback? onMorePressed;

  const BookListItemConfig({
    required this.title,
    required this.author,
    required this.progress,
    required this.imageAssetPath,
    required this.moreIcon, // এই লাইনটি যোগ করা হয়েছে
    this.onMorePressed,
  });
}