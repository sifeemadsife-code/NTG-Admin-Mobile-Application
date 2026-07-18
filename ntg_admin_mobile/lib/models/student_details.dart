class StudentSubject {
  final String subjectName;
  final double? midterm;
  final double? finalScore;
  final double total;
  StudentSubject(
      {required this.subjectName,
      this.midterm,
      this.finalScore,
      required this.total});
  factory StudentSubject.fromJson(Map<String, dynamic> j) => StudentSubject(
        subjectName: j['subjectName'] ?? '',
        midterm: (j['midterm'] as num?)?.toDouble(),
        finalScore: (j['finalScore'] as num?)?.toDouble(),
        total: (j['total'] as num?)?.toDouble() ?? 0,
      );
}

class StudentDetails {
  final int id;
  final String firstName, lastName, email;
  final String? grade;
  final int studentNumber, violationsCount;
  final double attendanceRate;
  final List<StudentSubject> subjects;
  StudentDetails(
      {required this.id,
      required this.firstName,
      required this.lastName,
      required this.email,
      this.grade,
      required this.studentNumber,
      required this.attendanceRate,
      required this.violationsCount,
      required this.subjects});
  factory StudentDetails.fromJson(Map<String, dynamic> j) => StudentDetails(
        id: j['id'],
        firstName: j['firstName'] ?? '',
        lastName: j['lastName'] ?? '',
        email: j['email'] ?? '',
        grade: j['grade'],
        studentNumber: j['studentNumber'] ?? 0,
        attendanceRate: (j['attendanceRate'] as num?)?.toDouble() ?? 0,
        violationsCount: j['violationsCount'] ?? 0,
        subjects: (j['subjects'] as List? ?? [])
            .map((e) => StudentSubject.fromJson(e))
            .toList(),
      );
  String get fullName => '$firstName $lastName';
}
