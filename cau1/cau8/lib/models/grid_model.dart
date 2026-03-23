import 'package:flutter/material.dart';

class GridModel {
  final int index;
  Color color;

  GridModel({required this.index, required this.color});

  void toggleColor() {
    color = color == Colors.blue.shade200 ? _randomColor(index) : Colors.blue.shade200;
  }

  static Color _randomColor(int index) {
    final List<Color> colors = [
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
      Colors.pink,
      Colors.indigo,
      Colors.amber,
      Colors.cyan,
    ];
    return colors[index % colors.length];
  }

  static List<GridModel> generateGrid(int count) {
    return List.generate(
      count,
          (i) => GridModel(index: i, color: Colors.blue.shade200),
    );
  }
}