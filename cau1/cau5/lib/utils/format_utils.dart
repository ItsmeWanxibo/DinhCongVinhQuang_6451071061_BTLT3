import 'package:flutter/material.dart';

class FormatUtils {
  static String formatOffset(Offset offset) {
    return 'X: ${offset.dx.toStringAsFixed(2)},  Y: ${offset.dy.toStringAsFixed(2)}';
  }
}