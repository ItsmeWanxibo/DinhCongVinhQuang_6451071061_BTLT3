import 'package:flutter/material.dart';
import '../models/drag_model.dart';

class DragCircle extends StatefulWidget {
  const DragCircle({super.key});

  @override
  State<DragCircle> createState() => _DragCircleState();
}

class _DragCircleState extends State<DragCircle> {
  static const double _circleSize = 80.0;
  late DragModel _dragModel;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _dragModel = DragModel(x: 160, y: 300);
  }

  void _onPanUpdate(DragUpdateDetails details, BoxConstraints constraints) {
    setState(() {
      _dragModel.updatePosition(details.delta.dx, details.delta.dy);
      _dragModel.clamp(
        0,
        constraints.maxWidth - _circleSize,
        0,
        constraints.maxHeight - _circleSize,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          children: [
            // Background hint
            Center(
              child: Text(
                'Kéo hình tròn\nđến bất kỳ vị trí nào',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade400,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            // Draggable circle
            Positioned(
              left: _dragModel.x,
              top: _dragModel.y,
              child: GestureDetector(
                onPanUpdate: (details) =>
                    _onPanUpdate(details, constraints),
                onPanStart: (_) => setState(() => _isDragging = true),
                onPanEnd: (_) => setState(() => _isDragging = false),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 50),
                  width: _circleSize,
                  height: _circleSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: _isDragging
                          ? [Colors.orangeAccent, Colors.deepOrange]
                          : [Colors.lightBlueAccent, Colors.blue],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: (_isDragging ? Colors.orange : Colors.blue)
                            .withOpacity(0.5),
                        blurRadius: _isDragging ? 20 : 10,
                        spreadRadius: _isDragging ? 4 : 2,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.circle,
                      color: Colors.white54,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),

            // Coordinate display
            Positioned(
              top: 12,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'X: ${_dragModel.x.toStringAsFixed(1)}   Y: ${_dragModel.y.toStringAsFixed(1)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}