import 'package:flutter/material.dart';

import '../models/app_bar_config.dart';
import '../models/app_bar_theme.dart' as CustomAppBarTheme;

class AppBarWidget extends StatelessWidget {
  final AppBarConfig config;
  final CustomAppBarTheme.AppBarTheme theme;

  const AppBarWidget({
    Key? key,
    required this.config,
    this.theme = const CustomAppBarTheme.AppBarTheme(),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // This widget now returns the Row directly to be placed in an AppBar's title
    return Padding(
      padding: const EdgeInsets.only(left: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Icon(Icons.waving_hand, size: 20, color: Colors.orange),
                  const SizedBox(width: 8),
                  Text(
                    config.greeting,
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                config.userName,
                style: TextStyle(
                  color: theme.userNameColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 18),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: theme.profileImageSize,
                  height: theme.profileImageSize,
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 224, 224, 224),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.asset(
                      config.profileImagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.person, size: 30),
                    ),
                  ),
                ),
                Positioned(
                  right: -3,
                  top: 0,
                  child: Container(
                    width: theme.notificationDotSize,
                    height: theme.notificationDotSize,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(2),
                      child: Container(
                        decoration: BoxDecoration(
                          color: theme.notificationDotColor,
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
