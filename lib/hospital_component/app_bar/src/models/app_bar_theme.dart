import 'package:flutter/material.dart';
import 'package:library_component_audio1/core/colors/Colors.dart';



class AppBarTheme {
  final Color backgroundColor;
  final Color userNameColor;
  final double profileImageSize;
  final double notificationDotSize;
  final Color notificationDotColor;

  const AppBarTheme({
    this.backgroundColor = AppColors.hospitalWhite,
    this.userNameColor = AppColors.hospitalTextPrimary,
    this.profileImageSize = 50.0,
    this.notificationDotSize = 15.0,
    this.notificationDotColor = AppColors.hospitalPrimary,
  });
}