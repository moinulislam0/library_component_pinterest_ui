import 'package:flutter/material.dart';
import 'package:library_component_audio1/audio_component/greeting/models/greeting_theme.dart';

class BookListItemTheme {
  final TextStyle titleStyle;
  final TextStyle authorStyle;
  final Color iconColor;
  final Color progressTrackColor;
  final Color progressValueColor;
  final double imageSize;
  final BorderRadius imageBorderRadius;

  const BookListItemTheme({
    this.titleStyle = const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w700,
      color: AppColors.primaryText,
      fontFamily: 'serif',
    ),
    this.authorStyle = const TextStyle(
      fontSize: 13,
      color: Color.fromARGB(255, 145, 143, 143),
    ),
    this.iconColor = AppColors.iconColor,
    this.progressTrackColor = AppColors.progressTrack,
    this.progressValueColor = AppColors.eventBlue,
    this.imageSize = 70.0,
    this.imageBorderRadius = const BorderRadius.all(Radius.circular(10.0)),
  });
}

class AppColors {
  static const Color primaryText = Color.fromARGB(255, 0, 0, 0);
  static const Color secondaryText = Color.fromARGB(255, 0, 0, 0);
  static const Color iconColor = Color.fromARGB(255, 0, 0, 0);
  static const Color progressTrack = Color.fromARGB(255, 0, 0, 0);
  static const Color eventBlue = Color.fromARGB(255, 0, 0, 255);
}
