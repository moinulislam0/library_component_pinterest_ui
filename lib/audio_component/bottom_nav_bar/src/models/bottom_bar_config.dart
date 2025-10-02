import 'package:flutter/material.dart';

// প্রতিটি নেভিগেশন আইটেমের জন্য একটি ডেটা মডেল
class BottomNavBarItemConfig {
  final IconData icon;
  final IconData? activeIcon; // নির্বাচিত হলে এই আইকনটি দেখানো হবে

  const BottomNavBarItemConfig({
    required this.icon,
    this.activeIcon,
  });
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