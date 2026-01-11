

import 'package:flutter/material.dart';

const textFieldColor= Color(0xffe5edf2);
const themeColor=Color.fromARGB(255, 247, 181, 0);
const disabledButtonColor=Color(0xff808080);
const lightTextBgColor = Color.fromRGBO(116, 116, 116, 1);
const transparentColor= Color.fromRGBO(116, 116, 116, 0);
const matteBlackColor= Color.fromRGBO(134, 134, 134, 1);
const textColor= Color.fromRGBO(89, 89, 89, 1);
const editColorBg= Color.fromRGBO(239, 237, 237, 1);
const popUpHeaderBg= Color.fromRGBO(245, 250, 255, 1);
const popUpHeaderConfirmationBg= Color.fromRGBO(244, 255, 235, 1);
const backPendingColor = Color.fromRGBO(255, 250, 237, 1);
const backApprovedColor = Color.fromRGBO(244, 255, 235, 1);

const backRegColor = Color.fromRGBO(255, 245, 248, 1);
const backPaidColor = Color.fromRGBO(58, 122, 9, 1);
const backBookedColor = Color.fromRGBO(244, 250, 255, 1);
const backRemovedColor = Color.fromRGBO(246, 246, 246, 1);
const pendingColor = Color.fromRGBO(240, 155, 43, 1);
const approvedColor = Color.fromRGBO(5, 148, 148, 1);
const rejectedColor = Color.fromRGBO(191, 57, 93, 1);
const bookedColor = Color.fromRGBO(0, 95, 179, 1);
const removedColor = Color.fromRGBO(141, 141, 141, 1);





MaterialColor customMaterialColor(Color color) {
  List strengths = <double>[.05];
  Map<int, Color> swatch = <int, Color>{};
  final int r = color.red, g = color.green, b = color.blue;

  for (int i = 1; i < 10; i++) {
    strengths.add(0.1 * i);
  }
  for (var strength in strengths) {
    final double ds = 0.5 - strength;
    swatch[(strength * 1000).round()] = Color.fromRGBO(
      r + ((ds < 0 ? r : (255 - r)) * ds).round(),
      g + ((ds < 0 ? g : (255 - g)) * ds).round(),
      b + ((ds < 0 ? b : (255 - b)) * ds).round(),
      1,
    );
  }
  return MaterialColor(color.value, swatch);
}