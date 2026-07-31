class Courses {
  final int id;
  final teacherId;
  final String teacherFirstName;
  final String teacherLastName;
  final int termId;
  final String courseType;
  final String courseName;
  final String description;
  final studyPlan;
  Courses(
      {required this.id,
      required this.teacherId,
      required this.teacherFirstName,
      required this.teacherLastName,
      required this.termId,
      required this.courseType,
      required this.courseName,
      required this.description,
      required this.studyPlan});
  factory Courses.fromJson(Map<String, dynamic> json) {
    return Courses(
      id: json['id'] as int,
      teacherId: json['teacherId'] ?? 0,
      teacherFirstName: json['teacherFirstName'] ?? '',
      teacherLastName: json['teacherLastName'] ?? '',
      termId: json['termId'] ?? 0,
      courseType: json['courseType'] ?? '',
      courseName: json['courseName'] ?? '',
      description: json['description'] ?? '',
      studyPlan: json['studyPlan'] ?? '',
    );
  }
  String get teacherFullName => '$teacherFirstName $teacherLastName';
}
