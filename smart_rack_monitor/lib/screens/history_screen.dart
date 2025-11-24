import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Historique des interventions',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          MaintenanceItem(
            title: 'Remplacement alimentation SBN-01',
            date: '05 Oct 2023',
            technician: 'Alice Dupont',
          ),
          MaintenanceItem(
            title: 'Maintenance préventive climatisation',
            date: '03 Oct 2023',
            technician: 'Luc Martin',
          ),
          MaintenanceItem(
            title: 'Mise à jour firmware onduleur',
            date: '28 Sep 2023',
            technician: 'Pierre Durant',
          ),
          MaintenanceItem(
            title: 'Vérification câblage baie 3',
            date: '25 Sep 2023',
            technician: 'David Marcus',
          ),
          MaintenanceItem(
            title: 'Nettoyage filtres ventilation',
            date: '15 Sep 2023',
            technician: 'Alice Dupont',
          ),
        ],
      ),
    );
  }
}

class MaintenanceItem extends StatelessWidget {
  final String title;
  final String date;
  final String technician;

  const MaintenanceItem({
    super.key,
    required this.title,
    required this.date,
    required this.technician,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(date, style: const TextStyle(color: Colors.grey)),
                const SizedBox(width: 16),
                const Icon(Icons.person, size: 16, color: Colors.grey),
                const SizedBox(width: 4),
                Text(
                  'Technicien: $technician',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
