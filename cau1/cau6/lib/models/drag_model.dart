import 'package:flutter/material.dart';

class DragModel {
  double x;
  double y;

  DragModel({required this.x, required this.y});

  void updatePosition(double dx, double dy) {
    x += dx;
    y += dy;
  }

  void clamp(double minX, double maxX, double minY, double maxY) {
    x = x.clamp(minX, maxX);
    y = y.clamp(minY, maxY);
  }
}