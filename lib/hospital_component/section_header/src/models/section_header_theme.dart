import 'package:flutter/material.dart';

import '../../../../core/colors/Colors.dart';

class SectionHeaderTheme {
  final TextStyle textStyle;
  final EdgeInsets padding;

  const SectionHeaderTheme({
    this.textStyle = const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: AppColors.hospitalTextPrimary,
    ),
    this.padding = const EdgeInsets.symmetric(horizontal: 24),
  });
}
