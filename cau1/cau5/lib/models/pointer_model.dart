import 'package:flutter/material.dart';

class PointerModel {
  final Offset position;

  const PointerModel({required this.position});

  String get displayX => 'X: ${position.dx.toStringAsFixed(2)}';
  String get displayY => 'Y: ${position.dy.toStringAsFixed(2)}';
  String get displayText => 'X: ${position.dx.toStringAsFixed(2)},  Y: ${position.dy.toStringAsFixed(2)}';
}