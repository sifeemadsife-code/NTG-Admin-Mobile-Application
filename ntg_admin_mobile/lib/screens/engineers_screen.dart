import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/teacher_list.dart';
import 'engineer_details_screen.dart';

class EngineersScreen extends StatefulWidget {
  const EngineersScreen({super.key});

  @override
  State<EngineersScreen> createState() => _EngineersScreenState();
}

class _EngineersScreenState extends State<EngineersScreen> {
  final _api = ApiService();
  late Future<List<TeacherList>> _future;

  @override
  void initState() {
    super.initState();
    _future = _api.getEngineers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Engineers'),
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
        onRefresh: () async => setState(() => _future = _api.getEngineers()),
        child: FutureBuilder<List<TeacherList>>(
          future: _future,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snap.hasError) {
              return Center(child: Text('Error: ${snap.error}'));
            }
            final list = snap.data ?? [];
            if (list.isEmpty) return const Center(child: Text('No engineers'));
            return ListView.separated(
              itemCount: list.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, i) {
                final e = list[i];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF620000),
                    child: Text(e.firstName.isNotEmpty ? e.firstName[0] : '?',
                        style: const TextStyle(color: Colors.white)),
                  ),
                  title: Text(e.fullName),
                  subtitle: Text('${e.education} • ${e.experience} yrs'),
                  trailing: Icon(Icons.circle,
                      size: 12, color: e.status ? Colors.red : Colors.green),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) =>
                            EngineerDetailsScreen(engineerId: e.id)),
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
