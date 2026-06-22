class ActivityLogModel {
  final String id;
  final String adminName;
  final String action;
  final DateTime timestamp;

  ActivityLogModel({
    required this.id,
    required this.adminName,
    required this.action,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'adminName': adminName,
    'action': action,
    'timestamp': timestamp.toIso8601String(),
  };

  factory ActivityLogModel.fromJson(Map<dynamic, dynamic> json) =>
      ActivityLogModel(
        id: json['id'],
        adminName: json['adminName'],
        action: json['action'],
        timestamp: DateTime.parse(json['timestamp']),
      );
}
