import 'package:flutter/material.dart';
import 'alerts_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';
import 'intervention_form_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardContent(),
    const AlertsScreen(),
    const HistoryScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FC),
      appBar: AppBar(
        title: const Text(
          'SmartRack Monitor',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Color(0xFF2E5BFF),
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon:
                const Icon(Icons.notifications_none, color: Color(0xFF2E5BFF)),
            onPressed: () {},
          ),
        ],
      ),
      floatingActionButton: _currentIndex == 2
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const InterventionFormScreen(),
                  ),
                );
              },
              backgroundColor: const Color(0xFF2E5BFF),
              child: const Icon(Icons.add, color: Colors.white),
            )
          : null,
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: const Color(0xFF2E5BFF),
          unselectedItemColor: const Color(0xFF8F9BB3),
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
          backgroundColor: Colors.white,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_outlined),
              activeIcon: Icon(Icons.dashboard),
              label: 'Tableau de bord',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.warning_amber_outlined),
              activeIcon: Icon(Icons.warning_amber),
              label: 'Alertes',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history_outlined),
              activeIcon: Icon(Icons.history),
              label: 'Interventions',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF2E5BFF), Color(0xFF00D4AA)],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2E5BFF).withOpacity(0.2),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.verified_user,
                          color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'État : Normal',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Tous les systèmes sont opérationnels',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Sensors Grid
          const Text(
            'Capteurs en Temps Réel',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1F36),
            ),
          ),
          const SizedBox(height: 16),

          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            children: const [
              SensorCard(
                title: 'Température',
                value: '24°C',
                unit: '',
                icon: Icons.thermostat,
                color: Color(0xFF00D4AA),
              ),
              SensorCard(
                title: 'Humidité',
                value: '45%',
                unit: '',
                icon: Icons.water_drop,
                color: Color(0xFF2E5BFF),
              ),
              SensorCard(
                title: 'Vibration',
                value: '0.8g',
                unit: '',
                icon: Icons.vibration,
                color: Color(0xFF00D4AA),
              ),
              SensorCard(
                title: 'Distance',
                value: '1.5m',
                unit: '',
                icon: Icons.social_distance,
                color: Color(0xFF2E5BFF),
              ),
              SensorCard(
                title: 'Tension',
                value: '230V',
                unit: '',
                icon: Icons.bolt,
                color: Color(0xFF00D4AA),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Equipment Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'État des équipements',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1F36),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E5BFF).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Tout',
                  style: TextStyle(
                    color: Color(0xFF2E5BFF),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          const EquipmentCard(
            name: 'Rack A-01',
            status: 'OK: 0,8g',
            temperature: '39°C',
            vibration: '1.2g',
            issues: 'Vibrations Température',
            statusColor: Color(0xFF00D4AA),
          ),
          const EquipmentCard(
            name: 'Serveur WEB-03',
            status: 'OK: 0,8g',
            temperature: '29°C',
            vibration: '',
            issues: 'Température',
            statusColor: Color(0xFFFFB946),
          ),
          const EquipmentCard(
            name: 'Rack B-04',
            status: 'OK: 0,8g',
            temperature: '24°C',
            vibration: '',
            issues: 'Température',
            statusColor: Color(0xFF00D4AA),
          ),
          const EquipmentCard(
            name: 'Serveur SGK-01',
            status: 'OK: 0,3g',
            temperature: '29°C',
            vibration: '',
            issues: 'Température',
            statusColor: Color(0xFF00D4AA),
          ),
        ],
      ),
    );
  }
}

class SensorCard extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final IconData icon;
  final Color color;

  const SensorCard({
    super.key,
    required this.title,
    required this.value,
    required this.unit,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 18, color: color),
                ),
                const Spacer(),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF8F9BB3),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class EquipmentCard extends StatelessWidget {
  final String name;
  final String status;
  final String temperature;
  final String vibration;
  final String issues;
  final Color statusColor;

  const EquipmentCard({
    super.key,
    required this.name,
    required this.status,
    required this.temperature,
    required this.vibration,
    required this.issues,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    name,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF1A1F36),
                    ),
                  ),
                ),
                const Icon(Icons.more_vert, size: 20, color: Color(0xFF8F9BB3)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildStatusChip(status, const Color(0xFF00D4AA)),
                if (vibration.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  _buildStatusChip(vibration, const Color(0xFFFFB946)),
                ],
                const SizedBox(width: 8),
                _buildStatusChip(temperature, const Color(0xFFFF6B6B)),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Alertes: $issues',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF8F9BB3),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
