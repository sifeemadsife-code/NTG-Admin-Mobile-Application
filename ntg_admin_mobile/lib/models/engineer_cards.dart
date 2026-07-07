class EngineerCards {
  final int students;
  final int reports;
  final double? rating;

  EngineerCards({required this.students, required this.reports, this.rating});

  factory EngineerCards.fromJson(Map<String, dynamic> json) {
    return EngineerCards(
      students: (json['students'] ?? 0) as int,
      reports: (json['reports'] ?? 0) as int,
      rating:
          json['rating'] == null ? null : (json['rating'] as num).toDouble(),
    );
  }
}
