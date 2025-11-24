import 'package:flutter/material.dart';
import '../models/equipment_model.dart';
import '../utils/helpers.dart';

class EquipmentCard extends StatelessWidget {
  final Equipment equipment;
  final VoidCallback? onTap;

  const EquipmentCard({super.key, required this.equipment, this.onTap});

  @override
  Widget build(BuildContext context) {
    Color getStatusColor() {
      switch (equipment.status) {
        case 'critical':
          return Colors.red;
        case 'warning':
          return Colors.orange;
        case 'normal':
          return Colors.green;
        default:
          return Colors.grey;
      }
    }

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      child: ListTile(
        leading: Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: getStatusColor(),
            shape: BoxShape.circle,
          ),
        ),
        title: Text(
          equipment.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Type: ${equipment.type}'),
            Text('Location: ${equipment.location}'),
            Text('Temp: ${equipment.temperature}°C'),
            Text('Vibration: ${equipment.vibration}g'),
          ],
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
