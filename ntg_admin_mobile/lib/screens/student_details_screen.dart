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
        title: const Text('Program Details'),
        foregroundColor: Colors.white,
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w900,
          fontSize: 28,
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF620000),
        toolbarHeight: 70,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomRight: Radius.circular(30),
            bottomLeft: Radius.circular(30),
          ),
        ),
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
              Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: const Color(0xFF620000),
                  child: Text(
                    '${d.id}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Center(
                child: Column(
                  children: [
                    Text(d.fullName,
                        style: const TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold)),
                    Text(d.email, style: const TextStyle(color: Colors.grey)),
                    Text('Grade: ${d.grade ?? '-'}'),
                    const SizedBox(height: 16),
                    Row(spacing: 15, children: [
                      Expanded(
                          child: _stat('Attendance', '${d.attendanceRate}%')),
                      Expanded(
                          child: _stat('Violations', '${d.violationsCount}')),
                    ]),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Text('Subjects',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              for (final s in d.subjects)
                ListTile(
                  title: Text(s.subjectName),
                  subtitle: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Text(
                        'Midterm: ${s.midterm ?? '-'}    Final: ${s.finalScore ?? '-'}'),
                  ),
                  trailing: Text('Total: ${s.total}'),
                ),
              const SizedBox(height: 30),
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
