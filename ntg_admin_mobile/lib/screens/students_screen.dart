import 'package:flutter/material.dart';
import 'package:ntg_flutter_viewer/screens/student_details_screen.dart';
import '../services/api_service.dart';
import '../models/student.dart';
import '../theme/app_layout.dart';

class StudentsScreen extends StatefulWidget {
  const StudentsScreen({super.key});

  @override
  State<StudentsScreen> createState() => _StudentsScreenState();
}

class _StudentsScreenState extends State<StudentsScreen> {
  final _api = ApiService();
  late Future<List<StudentModel>> _future;
  bool _isSearching = false;
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = _api.getStudents();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
        _query = '';
      }
    });
  }

  List<StudentModel> _filter(List<StudentModel> list) {
    if (_query.isEmpty) return list;
    final q = _query.toLowerCase();
    return list.where((s) {
      return s.fullName.toLowerCase().contains(q) ||
          (s.grade ?? '').toLowerCase().contains(q);
    }).toList();
  }

  Future<void> _refresh() async {
    final data = await _api.getStudents();
    if (!mounted) return;
    setState(() {
      _future = Future.value(data);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF620000),
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                cursorColor: Colors.white,
                decoration: const InputDecoration(
                  filled: false,
                  fillColor: Colors.transparent,
                  hintText: "Search Students..",
                  hintStyle: TextStyle(color: Colors.white70),
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  setState(() {
                    _query = value;
                  });
                },
              )
            : const Text('Students'),
        leading: Navigator.canPop(context)
            ? IconButton(
                tooltip: 'Back',
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.arrow_back),
              )
            : const Padding(
                padding: EdgeInsets.only(left: 15),
                child: Icon(
                  Icons.school_rounded,
                  color: Colors.white,
                  size: 40,
                ),
              ),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search,
                color: Colors.white, size: 30),
            onPressed: _toggleSearch,
          ),
        ],
        titleTextStyle: const TextStyle(
            color: Colors.white, fontWeight: FontWeight(900), fontSize: 28),
        backgroundColor: const Color(0xFF620000),
        toolbarHeight: 70,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.only(
          bottomRight: Radius.circular(30),
          bottomLeft: Radius.circular(30),
        )),
      ),
      body: AppListSurface(
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: FutureBuilder<List<StudentModel>>(
            future: _future,
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snap.hasError) {
                return Center(child: Text('Error: ${snap.error}'));
              }
              final list = _filter(snap.data ?? []);
              if (list.isEmpty)
                return Center(
                  child: Column(
                    spacing: 15,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        'lib/assets/images/warning.png',
                        width: 120,
                        height: 120,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.warning_amber_rounded,
                          size: 80,
                          color: Color(0xFF620000),
                        ),
                      ),
                      const Text('No students'),
                    ],
                  ),
                );
              ;
              return ListView.separated(
                itemCount: list.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, i) {
                  final s = list[i];
                  return AppListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => StudentDetailsScreen(
                            studentId: s.id,
                          ),
                        ),
                      );
                    },
                    leading: CircleAvatar(
                        child: Text(
                      '${s.id}',
                    )),
                    title: Text(s.fullName),
                    subtitle: Text('Grade: ${s.grade ?? '-'}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Chip(
                          label: Text(
                            s.status ? 'Inactive' : 'Active',
                            style: const TextStyle(color: Colors.white),
                          ),
                          backgroundColor: s.status
                              ? const Color(0xFF620000)
                              : const Color.fromARGB(255, 18, 145, 22),
                        ),
                        const SizedBox(width: 6),
                        const Icon(
                          Icons.arrow_right_sharp,
                          size: 30,
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
