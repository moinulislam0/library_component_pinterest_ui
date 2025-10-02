// file: book_list_item_theme.dart

import 'package:flutter/material.dart';
// আপনার AppColors ফাইল import করুন, যেমন: import 'package:your_app/theme/app_colors.dart';

class BookListItemTheme {
  final double imageSize;
  final BorderRadius imageBorderRadius;
  final TextStyle titleStyle;
  final TextStyle authorStyle;
  final Color iconColor;
  final Color progressTrackColor;
  final Color progressValueColor;

  const BookListItemTheme({
    this.imageSize = 70.0,
    this.imageBorderRadius = const BorderRadius.all(Radius.circular(12)),
    this.titleStyle = const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: Colors.black, // আপনার AppColors.primaryText ব্যবহার করতে পারেন
      fontFamily: 'serif',
    ),
    this.authorStyle = const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: Colors.grey, // আপনার AppColors.secondaryText ব্যবহার করতে পারেন
      fontFamily: 'poppins',
    ),
    this.iconColor = Colors.grey, // আপনার AppColors.iconColor ব্যবহার করতে পারেন
    this.progressTrackColor = Colors.black12,
    this.progressValueColor = Colors.blue, // আপনার AppColors.eventBlue ব্যবহার করতে পারেন
  });
}