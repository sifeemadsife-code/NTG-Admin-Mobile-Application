import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ntg_flutter_viewer/models/training_programs_list.dart';
import 'package:ntg_flutter_viewer/screens/program_details_screen.dart';
import '../services/api_service.dart';
import '../theme/app_layout.dart';

class TrainingProgramsScreen extends StatefulWidget {
  const TrainingProgramsScreen({super.key});

  @override
  State<TrainingProgramsScreen> createState() => _TrainingProgramsScreenState();
}

class _TrainingProgramsScreenState extends State<TrainingProgramsScreen> {
  final _api = ApiService();
  late Future<List<TrainingProgramsList>> _future;
  bool _isSearching = false;
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = _api.getPrograms();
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

  List<TrainingProgramsList> _filter(List<TrainingProgramsList> list) {
    if (_query.isEmpty) return list;
    final q = _query.toLowerCase();
    return list.where((e) {
      return e.programName.toLowerCase().contains(q);
    }).toList();
  }

  Future<void> _refresh() async {
    final data = await _api.getPrograms();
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
                  hintText: "Search Programs..",
                  hintStyle: TextStyle(color: Colors.white70),
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  setState(() {
                    _query = value;
                  });
                },
              )
            : const Text('Programs'),
        leading: const Padding(
          padding: EdgeInsets.only(left: 15),
          child: Icon(
            Icons.computer_rounded,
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
          child: FutureBuilder<List<TrainingProgramsList>>(
            future: _future,
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snap.hasError) {
                return Center(child: Text('Error: ${snap.error}'));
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
                      const Text('No training programs'),
                    ],
                  ),
                );
              }
              return ListView.separated(
                itemCount: list.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, i) {
                  final e = list[i];
                  return AppListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF620000),
                      child: Text('${e.id}',
                          style: const TextStyle(color: Colors.white)),
                    ),
                    title: Text(e.programName),
                    subtitle: Text(
                        '${e.gradeName ?? '-'} • ${DateFormat('dd/MM/yyyy').format(e.startDate)}'),
                    trailing: const Icon(
                      Icons.arrow_right_sharp,
                      size: 30,
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => ProgramDetailsScreen(
                                programId: e.id,
                                gradeName: e.gradeName,
                              )),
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
