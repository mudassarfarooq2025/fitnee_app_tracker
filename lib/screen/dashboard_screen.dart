import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';

import '../provider/activity_provider.dart';
import '../provider/auth_provider.dart';
import '../providers/activity_provider.dart';
import '../providers/auth_provider.dart';
import 'add_activity_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<ActivityProvider>(context);
    final today = DateTime.now();
    final todaySteps = prov.totalStepsOn(today);

    // Last 7 days steps
    final last7 = List.generate(7, (i) {
      final day = DateTime.now().subtract(Duration(days: 6 - i));
      return prov.totalStepsOn(day);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Provider.of<AuthProvider>(context, listen: false).logout();
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddActivityScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- Today’s Steps ---
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  "Today’s Steps: $todaySteps",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // --- Line Chart (Last 7 Days) ---
            Expanded(
              child: LineChart(
                LineChartData(
                  lineBarsData: [
                    LineChartBarData(
                      isCurved: true,
                      color: Colors.teal,
                      spots: List.generate(
                        7,
                            (i) => FlSpot(i.toDouble(), last7[i].toDouble()),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
