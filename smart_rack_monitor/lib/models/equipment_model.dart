class Equipment {
  final String id;
  final String name;
  final String type;
  final String status;
  final String location;
  final double temperature;
  final double vibration;
  final DateTime lastMaintenance;

  Equipment({
    required this.id,
    required this.name,
    required this.type,
    required this.status,
    required this.location,
    required this.temperature,
    required this.vibration,
    required this.lastMaintenance,
  });

  factory Equipment.fromJson(Map<String, dynamic> json) {
    return Equipment(
      id: json['_id'],
      name: json['name'],
      type: json['type'],
      status: json['status'],
      location: json['location'],
      temperature: (json['temperature'] as num).toDouble(),
      vibration: (json['vibration'] as num).toDouble(),
      lastMaintenance: DateTime.parse(json['lastMaintenance']),
    );
  }
}
