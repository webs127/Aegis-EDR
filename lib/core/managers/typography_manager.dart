import 'package:flutter/material.dart';

class AppTypography {
  static double scaleFont(BuildContext context, double size) {
    double scale = MediaQuery.of(context).textScaler.scale(size);
    return scale;
  }

  static TextStyle headline1(BuildContext context,
      {double size = 32,
      FontWeight fontWeight = FontWeight.w600,
      Color color = Colors.white}) {
    return TextStyle(
        fontSize: scaleFont(context, size),
        fontWeight: fontWeight,
        color: color);
  }

  static TextStyle headline2(BuildContext context,
      {double size = 24,
      FontWeight fontWeight = FontWeight.w600,
      Color color = Colors.white}) {
    return TextStyle(
        fontSize: scaleFont(context, size),
        fontWeight: fontWeight,
        color: color);
  }

  static TextStyle bodyLarge(BuildContext context,
      {double size = 18,
      FontWeight fontWeight = FontWeight.w600,
      Color color = Colors.white}) {
    return TextStyle(
        fontSize: scaleFont(context, size),
        fontWeight: fontWeight,
        color: color);
  }

  static TextStyle bodyMedium(BuildContext context) {
    return TextStyle(
        fontSize: scaleFont(context, 16),
        fontWeight: FontWeight.normal,
        color: Colors.white);
  }
}
