import 'package:flutter/material.dart';

class BottomNavBarItemConfig {
  final String label;
  final IconData iconData;

  const BottomNavBarItemConfig({required this.label, required this.iconData});
}

class BottomNavBarConfig {
  final List<BottomNavBarItemConfig> items;
  final int selectedIndex;
  final Function(int) onItemTapped;

  const BottomNavBarConfig({
    required this.items,
    required this.selectedIndex,
    required this.onItemTapped,
  });
}
