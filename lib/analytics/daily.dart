import 'package:flutter/material.dart';
import 'package:flutter_application_3/analytics/analysis_scaffold.dart';
 // Make sure this imports WeeklyAnalysisPage

class DailyAnalysisPage extends StatelessWidget {
  const DailyAnalysisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Expanded(
            child: AnalysisScaffold(
              title: 'Daily',
              xLabels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'],
              income: '\$4,320.00',
              expense: '-\$1,187.40',
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WeeklyAnalysisPage(),
                  ),
                );
              },
              child: const Text(" Weekly Analysis"),
            ),
          ),
        ],
      ),
    );
  }
}