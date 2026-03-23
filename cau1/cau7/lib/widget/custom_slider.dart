import 'package:flutter/material.dart';
import '../models/slider_model.dart';

class CustomSliderWidget extends StatefulWidget {
  const CustomSliderWidget({super.key});

  @override
  State<CustomSliderWidget> createState() => _CustomSliderWidgetState();
}

class _CustomSliderWidgetState extends State<CustomSliderWidget> {
  static const double _trackWidth = 300.0;
  static const double _trackHeight = 8.0;
  static const double _thumbSize = 28.0;

  late SliderModel _sliderModel;
  bool _isDragging = false;

  @override
  void initState() {
    super.initState();
    _sliderModel = SliderModel(
      initialValue: 0,
      trackWidth: _trackWidth,
      thumbSize: _thumbSize,
    );
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      final newDx = _sliderModel.thumbX + details.delta.dx;
      _sliderModel.updateFromDx(newDx);
    });
  }

  @override
  Widget build(BuildContext context) {
    final double fillWidth =
        (_sliderModel.value / 100) * _trackWidth;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Value display
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: Column(
            children: [
              Text(
                '${_sliderModel.displayValue}',
                style: const TextStyle(
                  fontSize: 52,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              Text(
                'Giá trị: ${_sliderModel.displayValue} / 100',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.blue.shade400,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 48),

        // Slider track + thumb
        SizedBox(
          width: _trackWidth,
          height: 60,
          child: Stack(
            alignment: Alignment.centerLeft,
            children: [
              // Background track
              Container(
                width: _trackWidth,
                height: _trackHeight,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              // Filled track
              AnimatedContainer(
                duration: const Duration(milliseconds: 30),
                width: fillWidth.clamp(0.0, _trackWidth),
                height: _trackHeight,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.lightBlue, Colors.blue],
                  ),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              // Thumb
              Positioned(
                left: _sliderModel.thumbX,
                child: GestureDetector(
                  onPanUpdate: _onPanUpdate,
                  onPanStart: (_) =>
                      setState(() => _isDragging = true),
                  onPanEnd: (_) =>
                      setState(() => _isDragging = false),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 80),
                    width: _thumbSize,
                    height: _thumbSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(
                        color: Colors.blue,
                        width: _isDragging ? 3.5 : 2.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.withOpacity(
                              _isDragging ? 0.5 : 0.3),
                          blurRadius: _isDragging ? 12 : 6,
                          spreadRadius: _isDragging ? 2 : 1,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // Min/Max labels
        SizedBox(
          width: _trackWidth,
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('0',
                  style: TextStyle(
                      color: Colors.grey, fontWeight: FontWeight.w500)),
              Text('100',
                  style: TextStyle(
                      color: Colors.grey, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
    );
  }
}