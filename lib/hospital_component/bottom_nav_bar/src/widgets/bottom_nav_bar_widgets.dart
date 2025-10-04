import 'package:flutter/material.dart';

import '../models/bottom_nav_bar_config.dart';
import '../models/bottom_nav_bar_theme.dart';

class BottomNavBarWidget extends StatelessWidget {
  final BottomNavBarConfig config;
  final BottomNavBarTheme theme;

  const BottomNavBarWidget({
    Key? key,
    required this.config,
    this.theme = const BottomNavBarTheme(),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      items: config.items
          .map(
            (item) => BottomNavigationBarItem(
              icon: Icon(item.iconData),
              label: item.label,
            ),
          )
          .toList(),
      currentIndex: config.selectedIndex,
      onTap: config.onItemTapped,
      selectedItemColor: theme.selectedItemColor,
      unselectedItemColor: theme.unselectedItemColor,
      backgroundColor: theme.backgroundColor,
      elevation: theme.elevation,
      type: BottomNavigationBarType.fixed,
      showUnselectedLabels: true,
    );
  }
}
