import 'package:flutter/material.dart';

import '../models/top_doctor_card_config.dart';
import '../models/top_doctor_card_theme.dart';

class TopDoctorCardWidget extends StatelessWidget {
  final TopDoctorCardConfig config;
  final TopDoctorCardTheme theme;

  const TopDoctorCardWidget({
    Key? key,
    required this.config,
    this.theme = const TopDoctorCardTheme(),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Determine colors based on the isActive flag from the config
    final Color cardColor = config.isActive
        ? theme.activeCardColor
        : theme.inactiveCardColor;
    final Color textColor = config.isActive
        ? theme.activeTextColor
        : theme.inactiveTextColor;
    final Color dateBoxColor = config.isActive
        ? theme.activeDateBoxColor
        : theme.inactiveDateBoxColor;

    return Container(
      width: theme.cardWidth,
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: theme.borderRadius,
      ),
      child: Row(
        children: [
          // Date Box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: dateBoxColor,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  config.date,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: theme.dateTextColor,
                  ),
                ),
                Text(
                  config.day,
                  style: TextStyle(
                    fontSize: 16,
                    color: theme.dateTextColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          // Appointment Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  config.time,
                  style: TextStyle(
                    fontSize: 14,
                    color: textColor.withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  config.doctorName,
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  config.specialty,
                  style: TextStyle(
                    fontSize: 14,
                    color: textColor.withOpacity(0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          // More Options Icon
          Icon(Icons.more_horiz, color: textColor.withOpacity(0.8), size: 20),
        ],
      ),
    );
  }
}
