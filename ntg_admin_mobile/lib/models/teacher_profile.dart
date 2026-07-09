class TeacherProfile {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String? address;
  final String? education;
  final String? employmentHistory;
  final int? numberOfYearsOfExperience;
  final DateTime? birthDate;
  final String? gender;
  final String? religion;
  final int? nationalNumber;
  final bool? status;

  TeacherProfile(
      {required this.id,
      required this.firstName,
      required this.lastName,
      required this.email,
      this.address,
      this.education,
      this.employmentHistory,
      this.numberOfYearsOfExperience,
      this.birthDate,
      this.gender,
      this.religion,
      this.nationalNumber,
      this.status});

  factory TeacherProfile.fromJson(Map<String, dynamic> json) {
    return TeacherProfile(
      id: json['id'] as int,
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      email: json['email'] ?? '',
      address: json['address'],
      education: json['education'],
      employmentHistory: json['employmentHistory'],
      numberOfYearsOfExperience: json['numberOfYearsOfExperience'],
      birthDate: json['birthDate'] != null ? DateTime.parse(json['birthDate']) : null,
      gender: json['gender'],
      religion: json['religion'],
      nationalNumber: json['nationalNumber'],
      status: json['status'],
    );
  }

  String get fullName => '$firstName $lastName';
}
