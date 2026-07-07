class EngineerFeedback {
  final int id;
  final String feedbackDate;
  final String feedback;
  final String? notes;
  final String byUserFirstName;
  final String byUserLastName;

  EngineerFeedback({
    required this.id,
    required this.feedbackDate,
    required this.feedback,
    this.notes,
    required this.byUserFirstName,
    required this.byUserLastName,
  });

  factory EngineerFeedback.fromJson(Map<String, dynamic> json) {
    return EngineerFeedback(
      id: json['id'] as int,
      feedbackDate: json['feedbackDate']?.toString() ?? '',
      feedback: json['feedback'] ?? '',
      notes: json['notes'],
      byUserFirstName: json['byUserFirstName'] ?? '',
      byUserLastName: json['byUserLastName'] ?? '',
    );
  }
}
