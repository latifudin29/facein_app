import 'package:flutter/material.dart';

class CustomColors {
  // Background
  static const primaryBackground = Color(0xFF000637);
  static const secondaryBackground = Color(0xFFDADADA);

  // Text
  static const whiteText = Color(0xFFFFFFFF);
  static const grayText = Color(0xFF9A9A9A);
  static const blackText = Color(0xFF000000);
  static const greenText = Color(0xFF52B53A);
  static const orangeText = Color(0xFFE99535);
  static const redText = Color(0xFFDB2C2C);

  // Other
  static const blue = Color.fromARGB(255, 17, 74, 187);
  static const dark = Color(0xFF373737);
  static const content = Color(0xFFEEEEEE);

  // Gradient
  static const primaryGradient = LinearGradient(
    colors: [primaryBackground, blue],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}
