import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary Colors
  static const Color primary = Color(0xFF4F46E5);
  static const Color secondary = Color(0xFF06B6D4);
  static const Color accent = Color(0xFF10B981);

  // Backgrounds
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Colors.white;

  // Text
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);

  // Status
  static const Color success = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  // Borders
  static const Color border = Color(0xFFE2E8F0);

  // Cards
  static const Color card = Colors.white;

  // Gradient
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [
      Color(0xFF4F46E5),
      Color(0xFF06B6D4),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Dashboard Gradients
  static const LinearGradient purpleGradient = LinearGradient(
    colors: [
      Color(0xFF6D5DF6),
      Color(0xFF8B7CFB),
    ],
  );

  static const LinearGradient greenGradient = LinearGradient(
    colors: [
      Color(0xFF10B981),
      Color(0xFF34D399),
    ],
  );

  static const LinearGradient orangeGradient = LinearGradient(
    colors: [
      Color(0xFFF59E0B),
      Color(0xFFFBBF24),
    ],
  );

  static const LinearGradient blueGradient = LinearGradient(
    colors: [
      Color(0xFF0EA5E9),
      Color(0xFF38BDF8),
    ],
  );
}