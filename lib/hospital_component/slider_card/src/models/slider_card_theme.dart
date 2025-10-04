import 'package:flutter/material.dart';

import '../../../../core/colors/Colors.dart';

class SliderCardTheme {
  final double height;
  final Color backgroundColor;
  final BorderRadius borderRadius;
  final EdgeInsets padding;
  final TextStyle titleStyle;
  final TextStyle subtitleStyle;

  const SliderCardTheme({
    this.height = 170.0,
    this.backgroundColor = AppColors.hospitalBannerBg,
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
    this.padding = const EdgeInsets.only(left: 16, right: 16, top: 14),
    this.titleStyle = const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: AppColors.hospitalBannerTitle,
    ),
    this.subtitleStyle = const TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: AppColors.hospitalTextSecondary,
    ),
  });
}
