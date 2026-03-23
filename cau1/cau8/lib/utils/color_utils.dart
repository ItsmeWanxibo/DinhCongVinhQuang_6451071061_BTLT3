import 'package:flutter/material.dart';

class ColorUtils {
  static Color getTextColor(Color background) {
    return background.computeLuminance() > 0.4
        ? Colors.black87
        : Colors.white;
  }
}