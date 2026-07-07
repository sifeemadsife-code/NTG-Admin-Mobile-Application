class StudentModel {
  final int id;
  final String firstName;
  final String lastName;
  final String? grade;
  final bool status;
  StudentModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.grade,
    required this.status,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      id: json['id'] as int,
      firstName: json['first_name'] ?? '',
      lastName: json['last_name'] ?? '',
      grade: json['grade'],
      status: json['status'] ?? false,
    );
  }

  String get fullName => '$firstName $lastName';
}
