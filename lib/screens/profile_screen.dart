import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../provider/task_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Access the TaskProvider
    final taskProvider = Provider.of<TaskProvider>(context);

    // Get data from provider
    final dailyCompletion = taskProvider.dailyCompletion;
    final categoryCounts = taskProvider.categoryCounts;
    final pendingTasks = taskProvider.pendingTasks;
    final completedTasks = taskProvider.completedTasks;

    return Scaffold(
      backgroundColor: const Color(0xFFF6E6FF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ─── Profile Header ─────────────────────
              Row(
                children: [
                  ClipOval(
                    child: Image.asset(
                      'assets/profile.jpg',
                      width: 60,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Expanded(
                              child: Text(
                                'Remelyn Jhane Tongcua',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SizedBox(width: 6),
                            CircleAvatar(
                              radius: 4,
                              backgroundColor: Colors.blue,
                            ),
                          ],
                        ),
                        const Text(
                          '@remelyn.tongcua',
                          style: TextStyle(color: Colors.black54),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade400,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text('Edit Profile'),
                ),
              ),
              const SizedBox(height: 24),

              // ─── Task Overview ──────────────────────
              const Text(
                'Task Overview',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _statCard(
                    icon: Icons.access_time,
                    label: 'Pending Tasks',
                    value: pendingTasks.toString(),
                  ),
                  const SizedBox(width: 12),
                  _statCard(
                    icon: Icons.check_circle,
                    label: 'Total Complete',
                    value: completedTasks.toString(),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // ─── Completion of Daily Tasks ──────────
              _darkCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Completion of Daily Tasks',
                      style: TextStyle(color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 150,
                      child: BarChart(
                        BarChartData(
                          alignment: BarChartAlignment.spaceAround,
                          maxY: (dailyCompletion.values.isEmpty)
                              ? 1
                              : dailyCompletion.values.reduce((a, b) => a > b ? a : b).toDouble() + 1,
                          titlesData: FlTitlesData(
                            bottomTitles: AxisTitles(
                              sideTitles: SideTitles(
                                showTitles: true,
                                getTitlesWidget: (value, _) {
                                  final days = dailyCompletion.keys.toList();
                                  if (value.toInt() >= 0 && value.toInt() < days.length) {
                                    return Text(
                                      days[value.toInt()],
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 12),
                                    );
                                  }
                                  return const Text('');
                                },
                              ),
                            ),
                            leftTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: true),
                            ),
                          ),
                          borderData: FlBorderData(show: false),
                          barGroups: dailyCompletion.entries
                              .toList()
                              .asMap()
                              .entries
                              .map((e) {
                            final index = e.key;
                            final entry = e.value;
                            return BarChartGroupData(
                              x: index,
                              barRods: [
                                BarChartRodData(
                                  toY: entry.value.toDouble(),
                                  color: Colors.blue,
                                  width: 16,
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // ─── Pending Tasks in Categories ─────────
              _darkCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Pending Tasks in Categories',
                      style: TextStyle(color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 150,
                      child: PieChart(
                        PieChartData(
                          sections: categoryCounts.entries.map((e) {
                            return PieChartSectionData(
                              value: e.value.toDouble(),
                              title: e.key,
                              color: _categoryColor(e.key),
                              radius: 50,
                              titleStyle: const TextStyle(
                                  color: Colors.white, fontSize: 12),
                            );
                          }).toList(),
                          sectionsSpace: 4,
                          centerSpaceRadius: 30,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Reusable Widgets ─────────────────────────
  static Widget _statCard({
    required IconData icon,
    required String value,
    required String label,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.blue),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _darkCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF3F4454),
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
  }

  static Color _categoryColor(String category) {
    switch (category) {
      case 'Personal':
        return Colors.blue;
      case 'Work':
        return Colors.lightBlue;
      case 'Birthday':
        return Colors.teal;
      case 'School':
        return Colors.indigo;
      default:
        return Colors.grey;
    }
  }
}

class _legend extends StatelessWidget {
  final String text;
  final Color color;

  const _legend(this.text, this.color);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          CircleAvatar(radius: 5, backgroundColor: color),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
