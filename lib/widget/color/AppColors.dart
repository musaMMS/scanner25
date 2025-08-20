import 'package:flutter/material.dart';

class AppColors {
  // Background colors (logo থেকে নেওয়া টোন অনুযায়ী)
  static const Color lightBlue = Color(0xFFE8F5FF);   // হালকা ব্যাকগ্রাউন্ড
  static const Color lightTeal = Color(0xFFDFFFEF);   // minty teal
  static const Color lightOrange = Color(0xFFFFF0E8); // warm background

  // Gradient buttons (logo এর blue shades দিয়ে)
  static const Color blueStart = Color(0xFF2D7CA0);  // Teal Blue
  static const Color blueMid   = Color(0xFF2F7C9F);  // Blue-Green
  static const Color blueEnd   = Color(0xFF317C9E);  // Ocean Blue

  // Secondary gradient (blue + orange)
  static const Color orangeStart = Color(0xFFE18248); // Warm Orange
  static const Color cyanEnd     = Color(0xFF117BAE); // Deep Cyan Blue

  // Common colors
  static const Color greyBox = Color(0xFFE0E0E0); // approx grey 300
  static const Color textGrey = Colors.black54;

  // Primary
  static const Color primary = Color(0xFF2D7CA0);   // Teal Blue
  static const Color secondary = Color(0xFFE18248); // Warm Orange
}
