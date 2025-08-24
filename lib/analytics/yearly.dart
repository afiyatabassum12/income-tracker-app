import 'package:flutter/material.dart';
import 'package:flutter_application_3/homepage.dart';


class YearlyAnalysisPage extends StatelessWidget {
  const YearlyAnalysisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AnalysisScaffold(
      
      title: 'Yearly',
      xLabels: ['2020', '2021', '2022', '2023'],
      income: '\$8,560.00',
      expense: '-\$2,430.00',
    );
  }
}