import 'package:flutter/material.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      body: Column(
        children: [
          // Header avec statistiques
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Centre d\'Alertes',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child:
                            const Icon(Icons.filter_list, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildAlertStat('Critiques', '2', Colors.red),
                      _buildAlertStat('Avertissements', '3', Colors.orange),
                      _buildAlertStat('Informations', '1', Colors.blue),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: const [
                AlertCard(
                  title: 'Température baie 14 anormale',
                  equipment: 'Serveur SIN-V5002',
                  severity: 'critical',
                  time: 'Il y a 5 min',
                  value: '42°C',
                ),
                AlertCard(
                  title: 'Charge CPU élevée',
                  equipment: 'Serveur SIN-AIP705',
                  severity: 'warning',
                  time: 'Il y a 15 min',
                  value: '85%',
                ),
                AlertCard(
                  title: 'Espace disque faible',
                  equipment: 'Serveur SIN-WE501',
                  severity: 'warning',
                  time: 'Il y a 1h',
                  value: '92%',
                ),
                AlertCard(
                  title: 'Liaison réseau anormale',
                  equipment: 'Switch SIN-CON001',
                  severity: 'critical',
                  time: 'Il y a 2h',
                  value: '500ms',
                ),
                AlertCard(
                  title: 'Mise à jour disponible',
                  equipment: 'Firmware PV-E006F1',
                  severity: 'info',
                  time: 'Il y a 1j',
                  value: 'v2.1.4',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertStat(String title, String count, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Text(
            count,
            style: TextStyle(
              color: color,
              fontSize: 16,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class AlertCard extends StatelessWidget {
  final String title;
  final String equipment;
  final String severity;
  final String time;
  final String value;

  const AlertCard({
    super.key,
    required this.title,
    required this.equipment,
    required this.severity,
    required this.time,
    required this.value,
  });

  Color getSeverityColor() {
    switch (severity) {
      case 'critical':
        return const Color(0xFFFF4757);
      case 'warning':
        return const Color(0xFFFFA502);
      case 'info':
        return const Color(0xFF2E5BFF);
      default:
        return const Color(0xFF8F9BB3);
    }
  }

  Color getSeverityBackground() {
    switch (severity) {
      case 'critical':
        return const Color(0xFFFF4757).withOpacity(0.1);
      case 'warning':
        return const Color(0xFFFFA502).withOpacity(0.1);
      case 'info':
        return const Color(0xFF2E5BFF).withOpacity(0.1);
      default:
        return const Color(0xFF8F9BB3).withOpacity(0.1);
    }
  }

  IconData getSeverityIcon() {
    switch (severity) {
      case 'critical':
        return Icons.error_outline;
      case 'warning':
        return Icons.warning_amber_outlined;
      case 'info':
        return Icons.info_outline;
      default:
        return Icons.notifications_none;
    }
  }

  String getSeverityText() {
    switch (severity) {
      case 'critical':
        return 'Critique';
      case 'warning':
        return 'Avertissement';
      case 'info':
        return 'Information';
      default:
        return 'Notification';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            // Indicateur de sévérité
            Container(
              width: 4,
              height: 60,
              decoration: BoxDecoration(
                color: getSeverityColor(),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 16),
            // Icône
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: getSeverityBackground(),
                shape: BoxShape.circle,
              ),
              child:
                  Icon(getSeverityIcon(), color: getSeverityColor(), size: 24),
            ),
            const SizedBox(width: 16),
            // Contenu
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: getSeverityColor().withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          getSeverityText(),
                          style: TextStyle(
                            color: getSeverityColor(),
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        time,
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF8F9BB3),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1F36),
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    equipment,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF8F9BB3),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            // Valeur
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: getSeverityColor().withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                value,
                style: TextStyle(
                  color: getSeverityColor(),
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
