import 'package:flutter/material.dart';
import 'package:library_component_audio1/core/colors/Colors.dart';


class BottomNavBarTheme {
  final Color selectedItemColor;
  final Color unselectedItemColor;
  final Color backgroundColor;
  final double elevation;

  const BottomNavBarTheme({
    this.selectedItemColor = AppColors.hospitalPrimary,
    this.unselectedItemColor = AppColors.hospitalTextSecondary,
    this.backgroundColor = AppColors.hospitalWhite,
    this.elevation = 2.0,
  });
}