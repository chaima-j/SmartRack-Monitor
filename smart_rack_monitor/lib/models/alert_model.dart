class Alert {
  final String id;
  final String title;
  final String description;
  final String equipment;
  final String severity; // 'critical', 'warning', 'info'
  final DateTime timestamp;
  final bool isResolved;

  Alert({
    required this.id,
    required this.title,
    required this.description,
    required this.equipment,
    required this.severity,
    required this.timestamp,
    this.isResolved = false,
  });

  factory Alert.fromJson(Map<String, dynamic> json) {
    return Alert(
      id: json['_id'],
      title: json['title'],
      description: json['description'],
      equipment: json['equipment'],
      severity: json['severity'],
      timestamp: DateTime.parse(json['timestamp']),
      isResolved: json['isResolved'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'equipment': equipment,
      'severity': severity,
      'isResolved': isResolved,
    };
  }
}
