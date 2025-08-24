import 'package:flutter/material.dart';
import 'package:flutter_application_3/analytics/yearly.dart';
import 'package:flutter_application_3/homepage.dart';

class MonthlyAnalysisPage extends StatelessWidget {
  const MonthlyAnalysisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Monthly Analysis'),
      ),
      body: Column(
        children: [
          const Expanded(
            child: AnalysisScaffold(
              title: 'Monthly',
              xLabels: ['Jan', 'Feb', 'Mar', 'Apr'],
              income: '\$7,200.00',
              expense: '-\$1,520.00',
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const YearlyAnalysisPage(),
                  ),
                );
              },
              child: const Text(" Yearly Analysis"),
            ),
          ),
        ],
      ),
    );
  }
}