class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.type,
    required this.priority,
    required this.body,
    required this.sentAt,
    required this.senderFirstName,
    required this.senderLastName,
  });

  final int id;
  final String title;
  final String type;
  final String priority;
  final String body;
  final String sentAt;
  final String senderFirstName;
  final String senderLastName;

  String get senderName => '$senderFirstName $senderLastName'.trim();

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      type: json['type'] ?? 'SYSTEM',
      priority: json['priority'] ?? 'NORMAL',
      body: json['body'] ?? '',
      sentAt: json['sentAt'] ?? '',
      senderFirstName: json['senderFirstName'] ?? '',
      senderLastName: json['senderLastName'] ?? '',
    );
  }
}
