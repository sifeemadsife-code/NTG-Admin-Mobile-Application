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
  bool _isSearching = false;
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = _api.getEngineers();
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

  List<TeacherList> _filter(List<TeacherList> list) {
    if (_query.isEmpty) return list;
    final q = _query.toLowerCase();
    return list.where((e) {
      return e.fullName.toLowerCase().contains(q) ||
          e.email.toLowerCase().contains(q) ||
          e.education.toLowerCase().contains(q);
    }).toList();
  }

  Future<void> _refresh() async {
    final data = await _api.getEngineers();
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
                decoration: const InputDecoration(
                  hintText: "Search Engineers..",
                  hintStyle: TextStyle(color: Colors.white),
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  setState(() {
                    _query = value;
                  });
                },
              )
            : const Text('Engineers'),
        leading: const Padding(
          padding: EdgeInsets.only(left: 15),
          child: Icon(
            Icons.engineering_outlined,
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
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Card(
          child: RefreshIndicator(
            onRefresh: _refresh,
            child: FutureBuilder<List<TeacherList>>(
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
                  return const Center(child: Text('No engineers'));
                return ListView.separated(
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, i) {
                    final e = list[i];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFF620000),
                        child: Text(
                            e.firstName.isNotEmpty ? e.firstName[0] : '?',
                            style: const TextStyle(color: Colors.white)),
                      ),
                      title: Text(e.fullName),
                      subtitle: Text('${e.education} • ${e.experience} yrs'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.circle,
                            size: 10,
                            color: e.status ? Colors.red : Colors.green,
                          ),
                          const SizedBox(width: 6),
                          const Icon(Icons.arrow_right_sharp),
                        ],
                      ),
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
        ),
      ),
    );
  }
}
