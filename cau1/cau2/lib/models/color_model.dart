import 'package:flutter/material.dart';

class ColorModel {
  final Color colorA;
  final Color colorB;

  const ColorModel({required this.colorA, required this.colorB});

  Color toggle(Color current) {
    return current == colorA ? colorB : colorA;
  }
}