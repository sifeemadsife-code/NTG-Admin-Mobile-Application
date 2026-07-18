import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/student_details.dart';
import '../models/student_evaluation.dart';

class StudentDetailsScreen extends StatefulWidget {
  final int studentId;
  const StudentDetailsScreen({super.key, required this.studentId});
  @override
  State<StudentDetailsScreen> createState() => _StudentDetailsScreenState();
}

class _StudentDetailsScreenState extends State<StudentDetailsScreen> {
  final _api = ApiService();
  late Future<_Data> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_Data> _load() async {
    final details = await _api.getStudentDetails(widget.studentId);
    final evals = await _api.getStudentEvaluations(widget.studentId);
    return _Data(details, evals);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Details'),
        backgroundColor: const Color(0xFF620000),
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<_Data>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          final d = snap.data!.details;
          final evals = snap.data!.evaluations;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(d.fullName,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              Text(d.email, style: const TextStyle(color: Colors.grey)),
              Text('Grade: ${d.grade ?? '-'}'),
              const SizedBox(height: 16),
              Row(children: [
                Expanded(child: _stat('Attendance', '${d.attendanceRate}%')),
                Expanded(child: _stat('Violations', '${d.violationsCount}')),
              ]),
              const SizedBox(height: 20),
              const Text('Subjects',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              for (final s in d.subjects)
                ListTile(
                  title: Text(s.subjectName),
                  subtitle: Text(
                      'Midterm: ${s.midterm ?? '-'}  Final: ${s.finalScore ?? '-'}'),
                  trailing: Text('${s.total}'),
                ),
              const SizedBox(height: 20),
              const Text('Evaluations',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              if (evals.isEmpty)
                const Text('No evaluations yet',
                    style: TextStyle(color: Colors.grey)),
              for (final e in evals)
                Card(
                  child: ListTile(
                    title: Text(e.evaluationText),
                    subtitle: Text(
                        '${e.evaluationDate} - ${e.userFirstName} ${e.userLastName}'),
                    trailing: Text('${e.score ?? '-'}'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _stat(String label, String value) => Card(
        color: const Color(0xFF620000),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14),
          child: Column(children: [
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
            Text(label,
                style: const TextStyle(color: Colors.white70, fontSize: 11)),
          ]),
        ),
      );
}

class _Data {
  final StudentDetails details;
  final List<StudentEvaluation> evaluations;
  _Data(this.details, this.evaluations);
}
