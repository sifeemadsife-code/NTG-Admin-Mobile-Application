import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import '../services/api_service.dart';
import '../models/teacher_profile.dart';
import '../models/engineer_cards.dart';
import '../models/engineer_feedback.dart';

class EngineerDetailsScreen extends StatefulWidget {
  final int engineerId;
  const EngineerDetailsScreen({super.key, required this.engineerId});

  @override
  State<EngineerDetailsScreen> createState() => _EngineerDetailsScreenState();
}

class _EngineerDetailsScreenState extends State<EngineerDetailsScreen> {
  final _api = ApiService();
  late Future<_DetailsData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_DetailsData> _load() async {
    final profile = await _api.getEngineerProfile(widget.engineerId);
    final cards = await _api.getEngineerCards(widget.engineerId);
    final feedback = await _api.getEngineerFeedback(widget.engineerId);
    return _DetailsData(profile: profile, cards: cards, feedback: feedback);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Engineer Details'),
        foregroundColor: Colors.white,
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
      body: FutureBuilder<_DetailsData>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text('Error: ${snap.error}'));
          }
          final d = snap.data!;
          final rating = d.cards.rating ?? 0;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: const Color(0xFF620000),
                  child: Text(
                    d.profile.firstName.isNotEmpty
                        ? d.profile.firstName[0]
                        : '?',
                    style: const TextStyle(color: Colors.white, fontSize: 28),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                  child: Text(d.profile.fullName,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold))),
              Center(
                  child: Card(
                color: (d.profile.status ?? false) ? Colors.red : Colors.green,
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                  child: Text((d.profile.status ?? false) ? 'Leave' : 'Active',
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white)),
                ),
              )),
              Center(
                  child: Text(d.profile.email,
                      style: const TextStyle(color: Colors.grey))),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                      child: _MiniStat(
                          label: 'Students',
                          value: '${d.cards.students}',
                          color: const Color(0xFF05172F))),
                  const SizedBox(width: 8),
                  Expanded(
                      child: _MiniStat(
                          label: 'Feedback',
                          value: '${d.feedback.length}',
                          color: const Color(0xFF8F0000))),
                  const SizedBox(width: 8),
                  Expanded(
                      child: _MiniStat(
                          label: 'Rating',
                          value: rating.toStringAsFixed(1),
                          color: const Color(0xFFDA7612))),
                ],
              ),
              const SizedBox(height: 24),
              const Text('Rating Overview',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              SizedBox(
                height: 160,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 2,
                    centerSpaceRadius: 45,
                    sections: [
                      PieChartSectionData(
                          value: rating,
                          color: const Color(0xFFDA7612),
                          title: '',
                          radius: 45),
                      PieChartSectionData(
                          value: (5 - rating).clamp(0, 5),
                          color: Colors.grey.shade300,
                          title: '',
                          radius: 45),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Professional Info',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              _InfoRow(label: 'Education', value: d.profile.education ?? '-'),
              _InfoRow(
                  label: 'Employment History',
                  value: d.profile.employmentHistory ?? '-'),
              _InfoRow(
                  label: 'Experience',
                  value: '${d.profile.numberOfYearsOfExperience ?? 0} years'),
              _InfoRow(label: 'Address', value: d.profile.address ?? '-'),
              _InfoRow(
                  label: 'Birth Date',
                  value:
                      "${d.profile.birthDate != null ? DateFormat('MMM dd, yyyy').format(d.profile.birthDate!) : 'N/A'}"),
              _InfoRow(
                  label: 'Gender',
                  value:
                      '${d.profile.gender == 'M' ? 'Male' : 'Female' ?? '-'}'),
              _InfoRow(
                  label: 'Religion', value: '${d.profile.religion ?? '-'}'),
              _InfoRow(
                  label: 'National Number',
                  value: '${d.profile.nationalNumber ?? '-'}'),
              const SizedBox(height: 24),
              const Text('Feedback',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              if (d.feedback.isEmpty)
                const Text('No feedback yet',
                    style: TextStyle(color: Colors.grey)),
              for (final f in d.feedback)
                Card(
                  child: ListTile(
                    title: Text(f.feedback),
                    subtitle: Text(
                        '${f.byUserFirstName} ${f.byUserLastName} • ${f.feedbackDate}'),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _DetailsData {
  final TeacherProfile profile;
  final EngineerCards cards;
  final List<EngineerFeedback> feedback;
  _DetailsData(
      {required this.profile, required this.cards, required this.feedback});
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _MiniStat(
      {required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold)),
            Text(label,
                style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
              width: 160,
              child: Text(label, style: const TextStyle(color: Colors.grey))),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
