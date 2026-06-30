import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF0057FF);
  static const primaryDark = Color(0xFF0040CC);
  static const primaryLight = Color(0xFFE8EEFF);
  static const secondary = Color(0xFF00C48C);
  static const secondaryLight = Color(0xFFE6F9F2);
  static const warning = Color(0xFFFFB800);
  static const warningLight = Color(0xFFFFF8E6);
  static const danger = Color(0xFFFF4D4F);
  static const dangerLight = Color(0xFFFFE8E8);
  static const dark = Color(0xFF111827);
  static const background = Color(0xFFF6F8FC);
  static const card = Color(0xFFFFFFFF);
  static const text = Color(0xFF1F2937);
  static const textSecondary = Color(0xFF6B7280);
  static const textLight = Color(0xFF9CA3AF);

  static const gradientPrimary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );

  static const gradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
  );
}