import 'package:flutter/material.dart';
import '../models/grid_model.dart';
import '../utils/color_utils.dart';

class ColorGrid extends StatefulWidget {
  const ColorGrid({super.key});

  @override
  State<ColorGrid> createState() => _ColorGridState();
}

class _ColorGridState extends State<ColorGrid> {
  final List<GridModel> _cells = GridModel.generateGrid(9);

  void _onTap(int index) {
    setState(() {
      _cells[index].toggleColor();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      itemCount: 9,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        final cell = _cells[index];
        return GestureDetector(
          onTap: () => _onTap(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              color: cell.color,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: cell.color.withOpacity(0.4),
                  blurRadius: 8,
                  spreadRadius: 1,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Center(
              child: Text(
                '${index + 1}',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: ColorUtils.getTextColor(cell.color),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}