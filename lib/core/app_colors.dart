import 'package:flutter/material.dart';

class AppColor {
  static const bg = Color(0xFFFFFCF5);
  static const bg2 = Color(0xFFF5F0E1);
  static const colorText = Color(0xFFE9C46A);
  static const accent = Color(0xFFE76F51);
  static const text = Color(0xFF8D5524);
  static const card = Colors.white;
}

final buttonStyle = ElevatedButton.styleFrom(
  backgroundColor: AppColor.card,
  foregroundColor: AppColor.accent,
  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  elevation: 4,
);