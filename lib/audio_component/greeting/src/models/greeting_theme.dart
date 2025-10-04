import 'package:flutter/material.dart';
import 'package:library_component_audio1/core/colors/Colors.dart';

class GreetingTheme {
  final TextStyle greetingStyle;
  final TextStyle userNameStyle;
  final TextStyle promptStyle;
  final double spacing;

  const GreetingTheme({
    this.greetingStyle = const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w400,
      color: AppColors.secondaryText,
      fontFamily: 'poppins',
    ),
    this.userNameStyle = const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: AppColors.secondaryText,
      fontFamily: 'poppins',
    ),
    this.promptStyle = const TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w400,
      color: AppColors.primaryText,
      fontFamily: 'poppins',
    ),
    this.spacing = 4.0,
  });
}

