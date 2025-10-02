// আপনার পাথ অনুযায়ী

// এখানে সেকশন হেডারের স্টাইল থাকবে।
import 'package:flutter/material.dart';

class SectionHeaderTheme {
  final TextStyle titleStyle;

  const SectionHeaderTheme({
    this.titleStyle = const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: Color(0xFF000000), // Black color
      fontFamily: 'poppins',
    ),
  });
}
