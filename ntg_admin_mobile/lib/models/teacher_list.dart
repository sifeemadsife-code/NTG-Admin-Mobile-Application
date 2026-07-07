class TeacherList {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String education;
  final bool status;
  final int experience;

  TeacherList({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.education,
    required this.status,
    required this.experience,
  });

  factory TeacherList.fromJson(Map<String, dynamic> json) {
    return TeacherList(
      id: json['id'] as int,
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      education: json['education'] ?? '',
      status: json['status'] ?? false,
      experience: (json['experience'] ?? 0) as int,
    );
  }

  String get fullName => '$firstName $lastName';
}
