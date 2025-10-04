import 'package:flutter/material.dart';
import 'package:library_component_audio1/audio_component/greeting/src/models/greeting_theme.dart';
import 'package:library_component_audio1/core/colors/Colors.dart';

class CurrentlyPlayingCardTheme {
  final Color cardBackgroundColor;
  final double cardBorderRadius;
  final double imageSize;
  final double imageBorderRadius;
  final Color playPauseIconColor;
  final double playPauseIconSize;
  final TextStyle titleStyle;
  final TextStyle authorStyle;
  final Color moreIconColor;
  final Color progressIndicatorBackgroundColor;
  final Color progressIndicatorValueColor;
  final double progressIndicatorHeight;

  const CurrentlyPlayingCardTheme({
    this.cardBackgroundColor = AppColors.playGrColor,
    this.cardBorderRadius = 20.0,
    this.imageSize = 70.0,
    this.imageBorderRadius = 12.0,
    this.playPauseIconColor = AppColors.background,
    this.playPauseIconSize = 30.0,
    this.titleStyle = const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: AppColors.primaryText,
      fontFamily: 'serif',
    ),
    this.authorStyle = const TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: Color.fromARGB(255, 122, 121, 121),
      fontFamily: 'poppins',
    ),
    this.moreIconColor = AppColors.iconColor,
    this.progressIndicatorBackgroundColor = Colors.transparent,
    this.progressIndicatorValueColor = AppColors.eventBlue,
    this.progressIndicatorHeight = 4.0,
  });
}
