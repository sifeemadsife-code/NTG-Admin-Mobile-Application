import 'package:flutter/material.dart';
import 'package:ntg_flutter_viewer/models/courses.dart';
import 'package:ntg_flutter_viewer/services/api_service.dart';
import 'package:ntg_flutter_viewer/theme/app_layout.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final _api = ApiService();
  late Future<List<Courses>> _future;
  bool _isSearching = false;
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = _api.getAllCourses();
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

  List<Courses> _filter(List<Courses> list) {
    if (_query.isEmpty) return list;
    final q = _query.toLowerCase();
    return list.where((e) {
      return e.courseName.toLowerCase().contains(q);
    }).toList();
  }

  Future<void> _refresh() async {
    final data = await _api.getAllCourses();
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
                    hintText: "Search Subjects...",
                    hintStyle: TextStyle(color: Colors.white70),
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {
                    setState(() {
                      _query = value;
                    });
                  },
                )
              : const Text('Subjects'),
          leading: const Padding(
            padding: EdgeInsets.only(left: 15),
            child: Icon(
              Icons.subject_sharp,
              color: Colors.white,
              size: 35,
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
                child: FutureBuilder<List<Courses>>(
                    future: _future,
                    builder: (context, snap) {
                      if (snap.connectionState != ConnectionState.done) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snap.hasError) {
                        return Center(child: Text('Error : ${snap.error}'));
                      }
                      final list = _filter(snap.data ?? []);
                      if (list.isEmpty) {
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
                              const Text('No subjects'),
                            ],
                          ),
                        );
                      }
                      return ListView.separated(
                          itemBuilder: (context, i) {
                            final s = list[i];
                            return AppListTile(
                              onTap: () {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(40),
                                    ),
                                  ),
                                  backgroundColor: const Color(0xFF620000),
                                  elevation: 30,
                                  showDragHandle: true,
                                  builder: (_) {
                                    return Padding(
                                      padding: const EdgeInsets.all(20),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Center(
                                            child: Text(
                                              s.courseName,
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 22,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 20),
                                          const Text(
                                            "Description",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(s.description,
                                              style: const TextStyle(
                                                color: Colors.white,
                                              )),
                                          const SizedBox(height: 15),
                                          Text("Teacher: ${s.teacherFullName}",
                                              style: const TextStyle(
                                                color: Colors.white,
                                              )),
                                          Text("Term: ${s.termId}",
                                              style: const TextStyle(
                                                color: Colors.white,
                                              )),
                                          const SizedBox(height: 15),
                                          Text("Study Plan: ${s.studyPlan}",
                                              style: const TextStyle(
                                                color: Colors.white,
                                              )),
                                          const SizedBox(height: 20),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              },
                              leading: CircleAvatar(
                                backgroundColor: const Color(0xFF620000),
                                child: Text(
                                  '${s.id}',
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                              title: Text(s.courseName),
                              subtitle:
                                  Text('${s.description}\nTerm: ${s.termId}'),
                              trailing: Text(s.teacherFullName),
                            );
                          },
                          separatorBuilder: (_, __) => const Divider(height: 1),
                          itemCount: list.length);
                    }))));
  }
}
