import 'package:flutter/material.dart';

// এই ক্লাসে অ্যাপ বারের স্টাইলিং সংক্রান্ত তথ্য থাকবে।
class AppBarTheme {
  final double logoSize;
  final double notificationIconSize;
  final Color notificationIconColor;
  final BorderRadius logoBorderRadius;

  const AppBarTheme({
    this.logoSize = 48.0,
    this.notificationIconSize = 28.0,
    this.notificationIconColor = Colors.black,
    this.logoBorderRadius = const BorderRadius.all(Radius.circular(30)),
  });
}
