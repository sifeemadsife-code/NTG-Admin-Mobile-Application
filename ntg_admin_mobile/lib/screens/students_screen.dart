import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/student.dart';

class StudentsScreen extends StatefulWidget {
  const StudentsScreen({super.key});

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  final _api = ApiService();
  late Future<List<StudentModel>> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.getStudents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Students'),
        titleTextStyle: const TextStyle(
            color: Colors.white, fontWeight: FontWeight(900), fontSize: 28),
        centerTitle: true,
        backgroundColor: const Color(0xFF620000),
        toolbarHeight: 70,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.only(
          bottomRight: Radius.circular(30),
          bottomLeft: Radius.circular(30),
        )),
      ),
      body: RefreshIndicator(
        onRefresh: () async => setState(() => _future = _api.getStudents()),
        child: FutureBuilder<List<StudentModel>>(
          future: _future,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snap.hasError) {
              return Center(child: Text('Error: ${snap.error}'));
            }
            final list = snap.data ?? [];
            if (list.isEmpty) return const Center(child: Text('No students'));
            return ListView.separated(
              itemCount: list.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final s = list[i];
                return ListTile(
                  leading: CircleAvatar(
                      child: Text(
                    '${s.id}',
                  )),
                  title: Text(s.fullName),
                  subtitle: Text('Grade: ${s.grade ?? '-'}'),
                  trailing: Chip(
                    label: Text(s.status ? 'Inactive' : 'Active',
                        style: TextStyle(color: Colors.white)),
                    backgroundColor: s.status
                        ? const Color(0xFF620000)
                        : const Color.fromARGB(255, 18, 145, 22),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
