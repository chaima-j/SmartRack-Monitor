class SensorData {
  final double temperature;
  final double humidity;
  final double vibration;
  final double distance;
  final double voltage;
  final DateTime timestamp;

  SensorData({
    required this.temperature,
    required this.humidity,
    required this.vibration,
    required this.distance,
    required this.voltage,
    required this.timestamp,
  });

  factory SensorData.fromJson(Map<String, dynamic> json) {
    return SensorData(
      temperature: (json['temperature'] as num).toDouble(),
      humidity: (json['humidity'] as num).toDouble(),
      vibration: (json['vibration'] as num).toDouble(),
      distance: (json['distance'] as num).toDouble(),
      voltage: (json['voltage'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
