class TrainingProgramsList {
  final int id;
  final String programName;
  final int totalStudents;
  final DateTime startDate;
  TrainingProgramsList({
    required this.id,
    required this.programName,
    required this.totalStudents,
    required this.startDate,
  });
  factory TrainingProgramsList.fromJson(Map<String, dynamic> json) {
    return TrainingProgramsList(
      id: json['id'] ?? 0,
      programName: json['program_name'] ?? '',
      totalStudents: json['total_students'] ?? 0,
      startDate: json['start_date'] != null
          ? DateTime.parse(json['start_date'])
          : DateTime.now(),
    );
  }
}
