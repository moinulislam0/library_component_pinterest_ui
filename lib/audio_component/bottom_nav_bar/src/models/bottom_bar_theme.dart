import 'package:flutter/material.dart';
import 'package:library_component_audio1/audio_component/greeting/src/models/greeting_theme.dart';
import 'package:library_component_audio1/core/colors/Colors.dart';

class BottomNavBarTheme {
  final Color backgroundColor;
  final double borderRadius;
  final List<BoxShadow> boxShadow;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final Color selectedItemColor;
  final Color unselectedItemColor;
  final double iconSize;

  const BottomNavBarTheme({
    this.backgroundColor = AppColors.playGrColor,
    this.borderRadius = 24.0,
    this.boxShadow = const [
      BoxShadow(color: Colors.black12, spreadRadius: 1, blurRadius: 10),
    ],
    this.padding = const EdgeInsets.symmetric(vertical: 15.0),
    this.margin = const EdgeInsets.only(bottom: 30, left: 40, right: 38),
    this.selectedItemColor = AppColors.eventBlue,
    this.unselectedItemColor = AppColors.iconColor,
    this.iconSize = 26.0,
  });
}
