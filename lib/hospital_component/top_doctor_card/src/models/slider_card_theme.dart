import 'package:flutter/material.dart';

import '../../../../core/colors/Colors.dart';

class TopDoctorCardTheme {
  // --- Sizing ---
  final double cardWidth;
  final BorderRadius borderRadius;

  // --- State-based Colors ---
  final Color activeCardColor;
  final Color inactiveCardColor;
  final Color activeTextColor;
  final Color inactiveTextColor;
  final Color activeDateBoxColor;
  final Color inactiveDateBoxColor;
  final Color
  dateTextColor; // The text inside the date box is always the same color

  const TopDoctorCardTheme({
    // Sizing
    this.cardWidth = 270.0,
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
    // Colors
    this.activeCardColor = AppColors.hospitalUpcomingAppointmentActive,
    this.inactiveCardColor = AppColors.hospitalUpcomingAppointmentInactive,
    this.activeTextColor = AppColors.hospitalWhite,
    this.inactiveTextColor = AppColors.hospitalTextPrimary,
    this.activeDateBoxColor = AppColors.hospitalDateBoxBg,
    this.inactiveDateBoxColor = AppColors.hospitalAppointmentDateBoxColor,
    this.dateTextColor = const Color(0XFFb2eff1),
  });
}
