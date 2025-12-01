import 'package:flutter/material.dart';

class ConstantColors {
  static const white = Color(0xFFFFFFFF);
  static const cardBackground = Color(0xFFF0F2F6);
  static const color2 = Color(0x80FDEF49);
  static const black = Color(0xFF000000);
  static const dailyAColor = Color(0xFFBC95DF);

  static const textColorDark = Color(0xFF252525);
  static const primaryColor = Color(0xff864912);

  static const brown = Color(0xFF854442);
  static const orange = Color(0xFFFF9800);
  static const pendingColor = Color(0xFFE5A91B);
  static const pink = Color(0xffec407a);
  static const pinNew = Color(0xCCFF2244);
  static const grey = Colors.grey;
  static const textColordarkNew = Color(0xff1e1e1e);
  static const lightGreyBorderColor = Color(0xff1e1e1e);
  static const red = Color(0xFFFF0000);
  static const clearAllNotification = Color(0xFFEB8E8D);
  static const redlight = Color(0x88FF0000);
  static const redDark = Color(0xFFD32F2F);
  static const deleteNotification = Color(0xFFFF5757);
  static const blue = Color(0xFF2196f3);
  static const green = Color(0xFF3c904c);

  Color hexToColor(String hex) {
    hex = hex.replaceAll("#", "");
    if (hex.length == 6) {
      hex = "FF$hex"; // add full opacity if alpha is not specified
    }
    return Color(int.parse("0x$hex"));
  }
}
