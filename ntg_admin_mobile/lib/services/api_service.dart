import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ntg_flutter_viewer/models/auth_response.dart';
import 'package:ntg_flutter_viewer/models/courses.dart';
import 'package:ntg_flutter_viewer/models/program_details.dart';
import 'package:ntg_flutter_viewer/models/report.dart';
import 'package:ntg_flutter_viewer/models/student_details.dart';
import 'package:ntg_flutter_viewer/models/student_evaluation.dart';
import 'package:ntg_flutter_viewer/models/training_programs_list.dart';
import '../models/teacher_list.dart';
import '../models/teacher_profile.dart';
import '../models/engineer_cards.dart';
import '../models/engineer_feedback.dart';
import '../models/student.dart';
import '../models/app_notification.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8080/api';
  Future<StudentDetails> getStudentDetails(int id) async {
    final res = await http.get(Uri.parse('$baseUrl/students/$id/details'));
    _checkStatus(res);
    return StudentDetails.fromJson(jsonDecode(res.body));
  }

  Future<List<StudentEvaluation>> getStudentEvaluations(int studentId) async {
    final res = await http
        .get(Uri.parse('$baseUrl/student-evaluations/student/$studentId'));
    _checkStatus(res);
    final List data = jsonDecode(res.body);
    return data.map((e) => StudentEvaluation.fromJson(e)).toList();
  }

  Future<List<ReportModel>> getInboxReports(int userId) async {
    final res = await http.get(Uri.parse('$baseUrl/reports/inbox/$userId'));
    _checkStatus(res);
    final List data = jsonDecode(res.body);
    return data.map((e) => ReportModel.fromJson(e)).toList();
  }

  Future<List<ReportModel>> getSentReports(int userId) async {
    final res = await http.get(Uri.parse('$baseUrl/reports/sent/$userId'));
    _checkStatus(res);
    final List data = jsonDecode(res.body);
    return data.map((e) => ReportModel.fromJson(e)).toList();
  }

  Future<List<AppNotification>> getNotifications(int userId) async {
    final res =
        await http.get(Uri.parse('$baseUrl/notifications/user/$userId'));
    _checkStatus(res);
    final List data = jsonDecode(res.body);
    return data.map((e) => AppNotification.fromJson(e)).toList();
  }

  Future<void> deleteNotification(int id) async {
    final res = await http.delete(Uri.parse('$baseUrl/notifications/$id'));
    _checkStatus(res);
  }

  Future<AuthResponse> login(String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception('Invalid email or password');
    }
    return AuthResponse.fromJson(jsonDecode(res.body));
  }

  Future<List<TeacherList>> getEngineers() async {
    final res = await http.get(Uri.parse('$baseUrl/teachers'));
    _checkStatus(res);
    final List data = jsonDecode(res.body);
    return data.map((e) => TeacherList.fromJson(e)).toList();
  }

  Future<List<Courses>> getAllCourses() async {
    final res = await http.get(Uri.parse('$baseUrl/courses'));
    _checkStatus(res);
    final List data = jsonDecode(res.body);
    print(res);
    return data.map((e) => Courses.fromJson(e)).toList();
  }

  Future<TeacherProfile> getEngineerProfile(int id) async {
    final res = await http.get(Uri.parse('$baseUrl/teachers/$id'));
    _checkStatus(res);
    return TeacherProfile.fromJson(jsonDecode(res.body));
  }

  Future<ProgramDetails> getProgramDetails(int id) async {
    final res = await http.get(Uri.parse('$baseUrl/training-programs/$id'));
    _checkStatus(res);
    return ProgramDetails.fromJson(jsonDecode(res.body));
  }

  Future<int> getProgramsCount() async {
    final res = await http.get(Uri.parse('$baseUrl/training-programs/count'));
    _checkStatus(res);
    return int.parse(res.body);
  }

  Future<int> getStudentsCount() async {
    final res = await http.get(Uri.parse('$baseUrl/students/count'));
    _checkStatus(res);
    return int.parse(res.body);
  }

  Future<EngineerCards> getEngineerCards(int id) async {
    final res = await http.get(Uri.parse('$baseUrl/teachers/$id/dashboard'));
    _checkStatus(res);
    return EngineerCards.fromJson(jsonDecode(res.body));
  }

  Future<List<EngineerFeedback>> getEngineerFeedback(int id) async {
    final res = await http.get(Uri.parse('$baseUrl/teachers/$id/feedback'));
    _checkStatus(res);
    final List data = jsonDecode(res.body);
    return data.map((e) => EngineerFeedback.fromJson(e)).toList();
  }

  Future<List<StudentModel>> getStudents() async {
    final res = await http.get(Uri.parse('$baseUrl/students'));
    _checkStatus(res);
    final List data = jsonDecode(res.body);
    return data.map((e) => StudentModel.fromJson(e)).toList();
  }

  Future<List<TrainingProgramsList>> getPrograms() async {
    final res = await http.get(Uri.parse('$baseUrl/training-programs'));
    _checkStatus(res);
    final List data = jsonDecode(res.body);
    return data.map((e) => TrainingProgramsList.fromJson(e)).toList();
  }

  void _checkStatus(http.Response res) {
    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw Exception('API error ${res.statusCode}: ${res.body}');
    }
  }
}
