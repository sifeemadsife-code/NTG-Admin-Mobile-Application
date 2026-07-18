class TrainingProgramsList {
  final int id;
  final String programName;
  final String? gradeName;
  final int totalStudents;
  final DateTime startDate;
  TrainingProgramsList(
      {required this.id,
      required this.programName,
      this.gradeName,
      required this.totalStudents,
      required this.startDate});
  factory TrainingProgramsList.fromJson(Map<String, dynamic> j) =>
      TrainingProgramsList(
        id: j['id'] ?? 0,
        programName: j['program_name'] ?? '',
        gradeName: j['grade_name'],
        totalStudents: j['total_students'] ?? 0,
        startDate: j['start_date'] != null
            ? DateTime.parse(j['start_date'])
            : DateTime.now(),
      );
}
