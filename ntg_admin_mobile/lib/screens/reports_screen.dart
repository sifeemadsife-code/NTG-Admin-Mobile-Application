import 'package:flutter/material.dart';
import '../models/report.dart';
import '../services/api_service.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final _api = ApiService();
  late Future<List<ReportModel>> _future;

  bool _isSearching = false;
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = _api.getReports();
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

  List<ReportModel> _filter(List<ReportModel> list) {
    if (_query.isEmpty) return list;

    final q = _query.toLowerCase();

    return list.where((r) {
      return r.userFirstName.toLowerCase().contains(q) ||
          r.userLastName.toLowerCase().contains(q) ||
          r.sentToFirstName.toLowerCase().contains(q) ||
          r.sentToLastName.toLowerCase().contains(q) ||
          r.content.toLowerCase().contains(q);
    }).toList();
  }

  Future<void> _refresh() async {
    final data = await _api.getReports();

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
        backgroundColor: const Color(0xFF620000),
        toolbarHeight: 70,
        leading: const Padding(
          padding: EdgeInsets.only(left: 15),
          child: Icon(
            Icons.description_outlined,
            color: Colors.white,
            size: 35,
          ),
        ),
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  hintText: "Search Reports...",
                  hintStyle: TextStyle(color: Colors.white),
                  border: InputBorder.none,
                ),
                onChanged: (value) {
                  setState(() {
                    _query = value;
                  });
                },
              )
            : const Text("Reports"),
        actions: [
          IconButton(
            icon: Icon(
              _isSearching ? Icons.close : Icons.search,
              color: Colors.white,
              size: 30,
            ),
            onPressed: _toggleSearch,
          ),
        ],
        titleTextStyle: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w900,
          fontSize: 28,
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Card(
          child: RefreshIndicator(
            onRefresh: _refresh,
            child: FutureBuilder<List<ReportModel>>(
              future: _future,
              builder: (context, snap) {
                if (snap.connectionState != ConnectionState.done) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snap.hasError) {
                  return Center(
                    child: Text('Error: ${snap.error}'),
                  );
                }

                final list = _filter(snap.data ?? []);

                if (list.isEmpty) {
                  return const Center(
                    child: Text('No reports'),
                  );
                }

                return ListView.separated(
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, i) {
                    final r = list[i];

                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: const Color(0xFF620000),
                        child: Text(
                          r.userFirstName.isNotEmpty
                              ? r.userFirstName[0]
                              : '?',
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                      title: Text(
                        '${r.userFirstName} ${r.userLastName}',
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'To: ${r.sentToFirstName} ${r.sentToLastName}',
                          ),
                          Text(
                            r.content,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                      trailing: Text(
                        r.createdAt,
                        style: const TextStyle(fontSize: 11),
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