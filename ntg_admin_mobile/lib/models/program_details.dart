class ProgramDetails {
  final int id;
  final int teacherId;
  final String teacherFirstName;
  final String teacherLastName;
  final String programName;
  final String programDescription;
  final DateTime startDate;
  final DateTime endDate;
  final String location;
  final String? createdAt;
  final int totalStudents;
  ProgramDetails({
    required this.id,
    required this.teacherId,
    required this.teacherFirstName,
    required this.teacherLastName,
    required this.programName,
    required this.programDescription,
    required this.startDate,
    required this.endDate,
    required this.location,
    this.createdAt,
    required this.totalStudents,
  });
  factory ProgramDetails.fromJson(Map<String, dynamic> json) {
    return ProgramDetails(
      id: json['id'] as int,
      teacherId: json['id'] as int,
      teacherFirstName: json['teacherFirstName'] ?? '',
      teacherLastName: json['teacherLastName'] ?? '',
      programName: json['programName'] ?? '',
      programDescription: json['programDescription'] ?? '',
      startDate: DateTime.parse(json['startDate']),
      endDate: DateTime.parse(json['endDate']),
      location: json['location'] ?? '',
      createdAt: json['createdAt'] ?? '',
      totalStudents: json['totalStudents'] ?? 0,
    );
  }
}
