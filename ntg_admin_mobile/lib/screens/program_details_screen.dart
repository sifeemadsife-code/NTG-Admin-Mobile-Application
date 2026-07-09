import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:ntg_flutter_viewer/models/program_details.dart';
import 'package:ntg_flutter_viewer/services/api_service.dart';

class ProgramDetailsScreen extends StatefulWidget {
  final int programId;

  const ProgramDetailsScreen({
    super.key,
    required this.programId,
  });

  @override
  State<ProgramDetailsScreen> createState() => _ProgramDetailsScreenState();
}

class _ProgramDetailsScreenState extends State<ProgramDetailsScreen> {
  final _api = ApiService();
  late Future<_DetailsData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_DetailsData> _load() async {
    final program = await _api.getProgramDetails(widget.programId);
    final totalStudents = await _api.getStudentsCount();

    return _DetailsData(
      program: program,
      totalStudents: totalStudents,
    );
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
      body: FutureBuilder<_DetailsData>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snap.hasError) {
            return Center(
              child: Text('Error: ${snap.error}'),
            );
          }

          final d = snap.data!;

          final enrolled = d.program.totalStudents.toDouble();
          final total = d.totalStudents.toDouble();

          final percentage = total == 0 ? 0 : (enrolled / total) * 100;

          return ListView(
            padding: const EdgeInsets.all(15),
            children: [
              Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: const Color(0xFF620000),
                  child: Text(
                    '${d.program.id}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                    ),
                  ),
                ),
              ),
              Center(
                child: Text(
                  d.program.programName,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Students Overview',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                height: 160,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 45,
                    sections: [
                      PieChartSectionData(
                        value: enrolled,
                        color: const Color(0xFF620000),
                        title: '${percentage.toStringAsFixed(1)}%',
                        titleStyle: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                        radius: 45,
                      ),
                      PieChartSectionData(
                        value: (total - enrolled).clamp(0, double.infinity),
                        color: Colors.grey.shade300,
                        title: '',
                        radius: 45,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'Program Info',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              _InfoRow(
                label: 'Engineer Name',
                value:
                    '${d.program.teacherFirstName} ${d.program.teacherLastName}',
              ),
              _InfoRow(
                label: 'Location',
                value: d.program.location ?? '-',
              ),
              _InfoRow(
                label: 'Total Students',
                value: '${d.program.totalStudents} Students',
              ),
              _InfoRow(
                label: 'Start Date',
                value: d.program.startDate != null
                    ? DateFormat('MMM dd, yyyy').format(d.program.startDate!)
                    : 'N/A',
              ),
              _InfoRow(
                label: 'End Date',
                value: d.program.endDate != null
                    ? DateFormat('MMM dd, yyyy').format(d.program.endDate!)
                    : 'N/A',
              ),
              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }
}

class _DetailsData {
  final ProgramDetails program;
  final int totalStudents;

  _DetailsData({
    required this.program,
    required this.totalStudents,
  });
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 160,
            child: Text(
              label,
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          Expanded(
            child: Text(value),
          ),
        ],
      ),
    );
  }
}
