import 'package:flutter/material.dart';

extension HexColor on Color {
  static Color hexString(String color) {
    color = color.replaceAll("#", "");
    if (color.length == 6) {
      color = "FF$color";
    }
    return Color(int.parse(color, radix: 16));
  }
}

class ColorManager {
  static Color black = HexColor.hexString("#000000");
  static Color white = HexColor.hexString("#FFFFFF");
  static Color border = HexColor.hexString("##EBEBEB");
  static Color primary = HexColor.hexString("#0F172A");
  static Color primary1 = HexColor.hexString("#1E2639");
  static Color appbar = HexColor.hexString("#151E2F");
  static Color blue = HexColor.hexString("#2563EB");
  static Color grey = HexColor.hexString("#707070");
  static Color green = HexColor.hexString("#10B981");
  static Color green1 = HexColor.hexString("#10B981");
  static Color red = HexColor.hexString("#EF4444");
  static Color blue1 = HexColor.hexString("#3B82F6");
  static Color yellow = HexColor.hexString("#F59E0B");
  static Color lightBlue = HexColor.hexString("#E6EEF9");
  static Color green2 = HexColor.hexString("#38C596");
  static Color blue2 = HexColor.hexString("#E8F0FE");
  static Color blueBorder = HexColor.hexString("#0C6CF6");
  static Color blue3 = HexColor.hexString("#E5EFFE");

}