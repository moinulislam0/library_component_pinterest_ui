import 'package:flutter/material.dart';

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

class AppColors {
  static const Color primaryText = Color(0xFF000000);
  static const Color secondaryText = Color(0xFF808080);
  static const Color iconColor = Color(0xFF666666);
  static const Color playGrColor = Color(0xFFF5F5F5);
  static const Color background = Color(0xFFFFFFFF);
  static const Color eventBlue = Color(0xFF0066FF);
}
