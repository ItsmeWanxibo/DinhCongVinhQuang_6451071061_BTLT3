import 'package:flutter/material.dart';
import '../models/pointer_model.dart';
import '../utils/format_utils.dart';

class PointerArea extends StatefulWidget {
  const PointerArea({super.key});

  @override
  State<PointerArea> createState() => _PointerAreaState();
}

class _PointerAreaState extends State<PointerArea> {
  PointerModel? _pointerModel;
  bool _isTouching = false;

  void _onPointerDown(PointerDownEvent event) {
    setState(() {
      _isTouching = true;
      _pointerModel = PointerModel(position: event.localPosition);
    });
  }

  void _onPointerMove(PointerMoveEvent event) {
    setState(() {
      _pointerModel = PointerModel(position: event.localPosition);
    });
  }

  void _onPointerUp(PointerUpEvent event) {
    setState(() {
      _isTouching = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Info box
        Container(
          width: double.infinity,
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: Column(
            children: [
              const Text(
                'Tọa độ con trỏ',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                _pointerModel != null
                    ? _pointerModel!.displayText
                    : 'Chưa chạm vào màn hình',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: _isTouching ? Colors.blue : Colors.black54,
                ),
              ),
            ],
          ),
        ),

        // Touch area
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Listener(
              onPointerDown: _onPointerDown,
              onPointerMove: _onPointerMove,
              onPointerUp: _onPointerUp,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: _isTouching
                      ? Colors.blue.shade100
                      : Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _isTouching ? Colors.blue : Colors.blue.shade200,
                    width: _isTouching ? 2.5 : 1.5,
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.touch_app,
                            size: 60,
                            color: Colors.blue.shade300,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Chạm vào đây',
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.blue.shade400,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (_pointerModel != null && _isTouching)
                      Positioned(
                        left: _pointerModel!.position.dx - 12,
                        top: _pointerModel!.position.dy - 12,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: Colors.blue.withOpacity(0.6),
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}