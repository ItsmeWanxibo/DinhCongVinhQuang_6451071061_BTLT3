import 'package:flutter/material.dart';
import '../models/card_model.dart';
import '../utils/snackbar_utils.dart';

class PressCard extends StatelessWidget {
  const PressCard({super.key});

  @override
  Widget build(BuildContext context) {
    final CardModel cardData = const CardModel(label: 'Press and hold me');

    return GestureDetector(
      onLongPress: () {
        SnackBarUtils.showMessage(context, 'Long press detected');
      },
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Container(
          width: 250,
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              colors: [Colors.blue, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: Text(
              cardData.label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}