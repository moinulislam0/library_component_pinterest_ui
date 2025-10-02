import 'package:flutter/material.dart';
import 'package:library_component_audio1/audio_component/bottom_nav_bar/src/models/bottom_bar_config.dart';
import 'package:library_component_audio1/audio_component/bottom_nav_bar/src/models/bottom_bar_theme.dart';

class BottomNavBarWidget extends StatelessWidget {
  final BottomNavBarConfig config;
  final BottomNavBarTheme theme;

  const BottomNavBarWidget({
    super.key,
    required this.config,
    this.theme = const BottomNavBarTheme(),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: theme.margin,
      child: Container(
        padding: theme.padding,
        decoration: BoxDecoration(
          color: theme.backgroundColor,
          borderRadius: BorderRadius.circular(theme.borderRadius),
          boxShadow: theme.boxShadow,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(config.items.length, (index) {
            final item = config.items[index];
            final isSelected = config.selectedIndex == index;

            return IconButton(
              onPressed: () => config.onItemTapped(index),
              icon: Icon(
                isSelected ? (item.activeIcon ?? item.icon) : item.icon,
                color: isSelected
                    ? theme.selectedItemColor
                    : theme.unselectedItemColor,
                size: theme.iconSize,
              ),
            );
          }),
        ),
      ),
    );
  }
}
