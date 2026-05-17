import 'package:flutter/material.dart';

abstract final class Tok {
  static const double xs = 4;
  static const double s = 8;
  static const double m = 12;
  static const double l = 16;
  static const double xl = 20;
  static const double xxl = 24;

  static const double rS = 8;
  static const double rM = 14;
  static const double rL = 18;
  static const double rXL = 24;
  static const double rXXL = 28;

  static const double glassSigma = 18;
  static Color glassColor = Colors.white.withValues(alpha: 0.07);
  static Color glassBorder = Colors.white.withValues(alpha: 0.10);

  static Color textPrimary = Colors.white;
  static Color textSecondary = Colors.white.withValues(alpha: 0.52);
  static Color textTertiary = Colors.white.withValues(alpha: 0.36);

  static const double navBarH = 44;
}
