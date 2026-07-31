import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:ntg_flutter_viewer/models/courses.dart';
import 'package:ntg_flutter_viewer/screens/settings.dart';
import 'package:ntg_flutter_viewer/screens/notifications_screen.dart';
import '../services/api_service.dart';
import '../models/teacher_list.dart';
import '../models/student.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _api = ApiService();
  late Future<_DashboardData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_DashboardData> _load() async {
    final engineers = await _api.getEngineers();
    final students = await _api.getStudents();
    final courses = await _api.getAllCourses();
    return _DashboardData(
        engineers: engineers, students: students, courses: courses);
  }

  Future<void> _refresh() async {
    final data = await _load();
    if (!mounted) return;
    setState(() {
      _future = Future.value(data);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        titleTextStyle: const TextStyle(
            color: Colors.white, fontWeight: FontWeight(900), fontSize: 28),
        backgroundColor: const Color(0xFF620000),
        leading: const Padding(
          padding: EdgeInsets.only(left: 15),
          child: Icon(
            Icons.dashboard,
            color: Colors.white,
            size: 35,
          ),
        ),
        toolbarHeight: 70,
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const NotificationsScreen())),
            icon: const Icon(Icons.notifications_outlined,
                color: Colors.white, size: 30),
          ),
          IconButton(
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => const Settings()));
              },
              icon: const Icon(
                Icons.settings,
                color: Colors.white,
                size: 35,
              ))
        ],
        actionsPadding: const EdgeInsets.only(right: 15),
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.only(
          bottomRight: Radius.circular(30),
          bottomLeft: Radius.circular(30),
        )),
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<_DashboardData>(
          future: _future,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snap.hasError) {
              return _ErrorView(message: '${snap.error}');
            }
            final data = snap.data!;
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    final cardWidth = constraints.maxWidth >= 720
                        ? (constraints.maxWidth - 24) / 3
                        : (constraints.maxWidth - 12) / 2;
                    return Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        SizedBox(
                          width: cardWidth,
                          child: _StatCard(
                            title: 'Engineers',
                            value: '${data.engineers.length}',
                            icon: Icons.engineering,
                            color: const Color(0xFF05172F),
                          ),
                        ),
                        SizedBox(
                          width: cardWidth,
                          child: _StatCard(
                            title: 'Students',
                            value: '${data.students.length}',
                            icon: Icons.school,
                            color: const Color(0xFF620000),
                          ),
                        ),
                        SizedBox(
                          width: cardWidth,
                          child: FutureBuilder<int>(
                            future: _api.getProgramsCount(),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const _StatCard(
                                  title: 'Programs',
                                  value: '...',
                                  icon: Icons.computer_rounded,
                                  color: Color(0xFF620000),
                                );
                              }

                              if (snapshot.hasError) {
                                return const _StatCard(
                                  title: 'Programs',
                                  value: '0',
                                  icon: Icons.computer_rounded,
                                  color: Color(0xFF620000),
                                );
                              }

                              return _StatCard(
                                title: 'Programs',
                                value: snapshot.data.toString(),
                                icon: Icons.computer_rounded,
                                color: const Color(0xFF620000),
                              );
                            },
                          ),
                        ),
                        SizedBox(
                          width: cardWidth,
                          child: _StatCard(
                            title: 'IT Subjects',
                            value: '${data.courses.length}',
                            icon: Icons.subject_rounded,
                            color: const Color(0xFF05172F),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 24),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Text('Experience by Engineer',
                      style:
                          TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(12, 18, 12, 8),
                    child: SizedBox(
                        height: 230,
                        child: _ExperienceBarChart(engineers: data.engineers)),
                  ),
                ),
                const SizedBox(height: 24),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Text('Students: Active vs Inactive',
                      style:
                          TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 12),
                Card(
                  child: SizedBox(
                      height: 220,
                      child: _StudentsStatusPieChart(students: data.students)),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _DashboardData {
  final List<TeacherList> engineers;
  final List<StudentModel> students;
  final List<Courses> courses;
  _DashboardData(
      {required this.engineers, required this.students, required this.courses});
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard(
      {required this.title,
      required this.value,
      required this.icon,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(height: 8),
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold)),
            Text(title, style: const TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}

class _ExperienceBarChart extends StatelessWidget {
  final List<TeacherList> engineers;
  const _ExperienceBarChart({required this.engineers});

  @override
  Widget build(BuildContext context) {
    engineers.sort((a, b) => b.experience.compareTo(a.experience));
    final top = engineers.take(3).toList();
    if (top.isEmpty) return const Center(child: Text('No data'));
    final maxExp =
        top.map((e) => e.experience).fold<int>(0, (a, b) => a > b ? a : b);
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: (maxExp).toDouble(),
        barTouchData: BarTouchData(enabled: true),
        titlesData: FlTitlesData(
          leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: true, reservedSize: 28)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final i = value.toInt();
                if (i < 0 || i >= top.length) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text("${top[i].firstName} ${top[i].lastName}",
                      style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF620000),
                          fontWeight: FontWeight.bold)),
                );
              },
            ),
          ),
          topTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        gridData: const FlGridData(show: true, drawVerticalLine: false),
        barGroups: [
          for (int i = 0; i < top.length; i++)
            BarChartGroupData(
              x: i,
              barRods: [
                BarChartRodData(
                  toY: top[i].experience.toDouble(),
                  color: const Color(0xFF620000),
                  width: 22,
                  borderRadius: BorderRadius.circular(5),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _StudentsStatusPieChart extends StatelessWidget {
  final List<StudentModel> students;
  const _StudentsStatusPieChart({required this.students});

  @override
  Widget build(BuildContext context) {
    if (students.isEmpty) return const Center(child: Text('No data'));
    final inactive = students.where((s) => s.status).length;
    final active = students.length - inactive;
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 40,
                sections: [
                  PieChartSectionData(
                    value: active.toDouble(),
                    title: '$active',
                    color: Colors.green,
                    radius: 60,
                    titleStyle: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  PieChartSectionData(
                    value: inactive.toDouble(),
                    title: '$inactive',
                    color: Colors.red,
                    radius: 60,
                    titleStyle: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ),
        const _LegendDot(color: Colors.green, label: 'Active'),
        const SizedBox(width: 12),
        const _LegendDot(color: Colors.red, label: 'Inactive'),
        const SizedBox(width: 16),
      ],
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label),
      ],
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  const _ErrorView({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child:
            Text('Error loading data:\n$message', textAlign: TextAlign.center),
      ),
    );
  }
}
