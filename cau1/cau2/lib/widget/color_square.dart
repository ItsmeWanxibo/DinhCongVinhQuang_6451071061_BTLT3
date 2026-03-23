import 'package:flutter/material.dart';
import '../models/color_model.dart';

class ColorSquare extends StatefulWidget {
  const ColorSquare({super.key});

  @override
  State<ColorSquare> createState() => _ColorSquareState();
}

class _ColorSquareState extends State<ColorSquare> {
  final ColorModel _colorModel = const ColorModel(
    colorA: Colors.blue,
    colorB: Colors.red,
  );

  Color _currentColor = Colors.blue;

  void _onDoubleTap() {
    setState(() {
      _currentColor = _colorModel.toggle(_currentColor);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onDoubleTap: _onDoubleTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: _currentColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: _currentColor.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Center(
          child: Text(
            'Double Tap!',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}