import 'package:flutter/material.dart';
import '../models/report.dart';
import '../services/api_service.dart';
import '../services/auth_storage.dart';
import '../theme/app_layout.dart';

enum _ReportType { inbox, sent }

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final _api = ApiService();
  late Future<List<ReportModel>> _future;
  _ReportType _reportType = _ReportType.inbox;

  bool _isSearching = false;
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = _loadReports();
  }

  Future<List<ReportModel>> _loadReports([_ReportType? type]) async {
    final userId = await AuthStorage.getUserId();
    return (type ?? _reportType) == _ReportType.inbox
        ? _api.getInboxReports(userId)
        : _api.getSentReports(userId);
  }

  void _changeReportType(_ReportType type) {
    if (_reportType == type) return;
    setState(() {
      _reportType = type;
      _future = _loadReports(type);
    });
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
    final requestedType = _reportType;
    final data = await _loadReports(requestedType);

    if (!mounted || _reportType != requestedType) return;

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
                cursorColor: Colors.white,
                decoration: const InputDecoration(
                  filled: false,
                  fillColor: Colors.transparent,
                  hintText: "Search Reports...",
                  hintStyle: TextStyle(color: Colors.white70),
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
      body: AppListSurface(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: ChoiceChip(
                      label: const Text('Received'),
                      selected: _reportType == _ReportType.inbox,
                      onSelected: (_) => _changeReportType(_ReportType.inbox),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ChoiceChip(
                      label: const Text('Sent'),
                      selected: _reportType == _ReportType.sent,
                      onSelected: (_) => _changeReportType(_ReportType.sent),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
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
                            Text(
                              _reportType == _ReportType.inbox
                                  ? 'No received reports'
                                  : 'No sent reports',
                            ),
                          ],
                        ),
                      );
                    }

                    return ListView.separated(
                      itemCount: list.length,
                      separatorBuilder: (_, __) => const Divider(height: 1),
                      itemBuilder: (context, i) {
                        final r = list[i];
                        final displayName = _reportType == _ReportType.inbox
                            ? '${r.userFirstName} ${r.userLastName}'
                            : '${r.sentToFirstName} ${r.sentToLastName}';

                        return AppListTile(
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFF620000),
                            child: Text(
                              displayName.trim().isNotEmpty
                                  ? displayName.trim()[0]
                                  : '?',
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                          title: Text(displayName),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _reportType == _ReportType.inbox
                                    ? 'From: ${r.userFirstName} ${r.userLastName}'
                                    : 'To: ${r.sentToFirstName} ${r.sentToLastName}',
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
          ],
        ),
      ),
    );
  }
}
