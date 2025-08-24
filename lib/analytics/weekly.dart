import 'package:flutter/material.dart';
import 'package:flutter_application_3/analytics/analysis_scaffold.dart';
 // WeeklyAnalysisPage
import 'package:flutter_application_3/monthly.dart'; // MonthlyAnalysisPage

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Finance Analysis',
      home: Weekly(),
    );
  }
}

class Weekly extends StatelessWidget {
  const Weekly({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Finance Analysis'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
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
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MonthlyAnalysisPage(),
                  ),
                );
              },
              child: const Text("Go to Monthly Analysis"),
            ),
          ],
        ),
      ),
    );
  }
}