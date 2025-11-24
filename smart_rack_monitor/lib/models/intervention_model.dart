class Intervention {
  final String id;
  final String title;
  final String description;
  final String equipment;
  final String technician;
  final String type;
  final String priority;
  final String status;
  final DateTime scheduledDate;
  final DateTime? completedDate;
  final int estimatedDuration; // in minutes
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  Intervention({
    required this.id,
    required this.title,
    required this.description,
    required this.equipment,
    required this.technician,
    required this.type,
    required this.priority,
    required this.status,
    required this.scheduledDate,
    this.completedDate,
    required this.estimatedDuration,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Intervention.fromJson(Map<String, dynamic> json) {
    return Intervention(
      id: json['_id'] ?? json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      equipment: json['equipment'] ?? '',
      technician: json['technician'] ?? '',
      type: json['type'] ?? '',
      priority: json['priority'] ?? 'medium',
      status: json['status'] ?? 'scheduled',
      scheduledDate:
          DateTime.parse(json['scheduledDate'] ?? DateTime.now().toString()),
      completedDate: json['completedDate'] != null
          ? DateTime.parse(json['completedDate'])
          : null,
      estimatedDuration: json['estimatedDuration'] ?? 60,
      notes: json['notes'],
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toString()),
      updatedAt: DateTime.parse(json['updatedAt'] ?? DateTime.now().toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'equipment': equipment,
      'technician': technician,
      'type': type,
      'priority': priority,
      'status': status,
      'scheduledDate': scheduledDate.toIso8601String(),
      'estimatedDuration': estimatedDuration,
      'notes': notes,
    };
  }

  String get formattedScheduledDate {
    return '${scheduledDate.day}/${scheduledDate.month}/${scheduledDate.year}';
  }

  String get formattedTime {
    return '${scheduledDate.hour.toString().padLeft(2, '0')}:${scheduledDate.minute.toString().padLeft(2, '0')}';
  }

  bool get isCompleted =>
      status.toLowerCase() == 'terminé' || status.toLowerCase() == 'completed';
  bool get isInProgress =>
      status.toLowerCase() == 'en cours' ||
      status.toLowerCase() == 'in progress';
  bool get isScheduled =>
      status.toLowerCase() == 'planifié' || status.toLowerCase() == 'scheduled';
}
