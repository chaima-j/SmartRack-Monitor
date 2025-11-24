import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../utils/helpers.dart';

class SensorCard extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final String type;

  const SensorCard({
    super.key,
    required this.title,
    required this.value,
    required this.unit,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    Color getCardColor() {
      final double numericValue = double.tryParse(value) ?? 0;
      switch (type) {
        case 'temperature':
          return numericValue > AppConstants.maxTemperature
              ? Colors.red.shade100
              : Colors.green.shade100;
        case 'vibration':
          return numericValue > AppConstants.maxVibration
              ? Colors.orange.shade100
              : Colors.green.shade100;
        case 'voltage':
          return (numericValue < AppConstants.minVoltage ||
                  numericValue > AppConstants.maxVoltage)
              ? Colors.red.shade100
              : Colors.green.shade100;
        default:
          return Colors.blue.shade100;
      }
    }

    Color getTextColor() {
      final double numericValue = double.tryParse(value) ?? 0;
      switch (type) {
        case 'temperature':
          return numericValue > AppConstants.maxTemperature
              ? Colors.red
              : Colors.green;
        case 'vibration':
          return numericValue > AppConstants.maxVibration
              ? Colors.orange
              : Colors.green;
        case 'voltage':
          return (numericValue < AppConstants.minVoltage ||
                  numericValue > AppConstants.maxVoltage)
              ? Colors.red
              : Colors.green;
        default:
          return Colors.blue;
      }
    }

    return Card(
      elevation: 2,
      color: getCardColor(),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: getTextColor(),
              ),
            ),
            Text(
              unit,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
