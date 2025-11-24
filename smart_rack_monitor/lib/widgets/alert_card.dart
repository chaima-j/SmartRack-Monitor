import 'package:flutter/material.dart';
import '../models/alert_model.dart';
import '../utils/helpers.dart';

class AlertCard extends StatelessWidget {
  final Alert alert;
  final VoidCallback? onResolve;
  final bool showResolveButton;

  const AlertCard({
    super.key,
    required this.alert,
    this.onResolve,
    this.showResolveButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4.0),
      color: Helpers.getSeverityColor(alert.severity).withOpacity(0.1),
      child: ListTile(
        leading: Icon(
          Helpers.getSeverityIcon(alert.severity),
          color: Helpers.getSeverityColor(alert.severity),
        ),
        title: Text(
          alert.title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Helpers.getSeverityColor(alert.severity),
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(alert.description),
            Text(
              'Equipment: ${alert.equipment}',
              style: const TextStyle(fontSize: 12),
            ),
            Text(
              Helpers.formatDateTime(alert.timestamp),
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
        trailing: showResolveButton && !alert.isResolved
            ? IconButton(
                icon: const Icon(Icons.check_circle, color: Colors.green),
                onPressed: onResolve,
              )
            : null,
      ),
    );
  }
}
