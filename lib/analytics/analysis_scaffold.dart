import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_application_3/appcolors.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter_application_3/analytics/daily.dart';
import 'package:flutter_application_3/monthly.dart';
import 'package:flutter_application_3/analytics/yearly.dart';

class AnalysisScaffold extends StatelessWidget {
  final String title;
  final List<String> xLabels;
  final String income;
  final String expense;

  const AnalysisScaffold({
    super.key,
    required this.title,
    required this.xLabels,
    required this.income,
    required this.expense,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: const Color.fromARGB(255, 68, 177, 255),
        color: const Color.fromARGB(255, 74, 68, 255),
        items: const [
          Icon(Icons.home, color: Colors.white),
          Icon(Icons.analytics, color: Colors.white),
          Icon(Icons.compare_arrows, color: Colors.white),
          Icon(Icons.layers, color: Colors.white),
          Icon(Icons.person, color: Colors.white),
        ],
      ),
      backgroundColor: AppColors.primaryBlue,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.primaryBlue,
        leading: const Icon(Icons.arrow_back_ios, color: AppColors.textWhite),
        title: const Text(
          'Quickly Analysis',
          style: TextStyle(
            color: AppColors.textWhite,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: const [
          Icon(Icons.notifications_none_outlined, color: AppColors.textWhite),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          _headerCard(),
          const SizedBox(height: 24),
          _contentCard(context),
        ],
      ),
    );
  }

  // ────────────────────────────────────────────────
  Widget _headerCard() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Column(
              children: const [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.savings_outlined,
                      color: AppColors.primaryBlue, size: 28),
                ),
                SizedBox(height: 8),
                Text(
                  'Savings\nOn Goals',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: AppColors.textWhite),
                ),
              ],
            ),
            const Spacer(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                Text('Revenue Last Week',
                    style: TextStyle(fontSize: 12, color: AppColors.textWhite)),
                SizedBox(height: 4),
                Text('\$4,000.00',
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textWhite)),
                SizedBox(height: 8),
                Text('Food Last Week',
                    style: TextStyle(fontSize: 12, color: AppColors.textWhite)),
              ],
            )
          ],
        ),
      );

  // ────────────────────────────────────────────────
  Widget _contentCard(BuildContext context) => Expanded(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: const BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$title Expenses',
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black)),
                const SizedBox(height: 16),
                _barChart(),
                const SizedBox(height: 24),
                _buildTxn(Icons.payments_outlined, 'Salary', 'Monthly',
                    '\$4,000.00', '18:27 · Apr 30', context),
                _buildTxn(Icons.shopping_cart_outlined, 'Groceries', 'Pantry',
                    '-\$100.00', '17:00 · Apr 24', context),
                _buildTxn(Icons.home_outlined, 'Rent', 'House', '-\$674.40',
                    '08:30 · Apr 15', context),
              ],
            ),
          ),
        ),
      );

  // ────────────────────────────────────────────────
  Widget _barChart() => Container(
        height: 180,
        decoration: BoxDecoration(
          color: AppColors.chartBackground,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: BarChart(
            BarChartData(
              barGroups: List.generate(
                xLabels.length,
                (i) => BarChartGroupData(x: i, barRods: [
                  BarChartRodData(
                    toY: ((i + 1) * 1.7).toDouble(),
                    color: i.isEven
                        ? AppColors.successGreen
                        : AppColors.primaryBlue,
                    width: 14,
                    borderRadius: BorderRadius.circular(6),
                  ),
                ]),
              ),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (val, _) => Text(
                      xLabels[val.toInt()],
                      style: const TextStyle(fontSize: 10),
                    ),
                  ),
                ),
                leftTitles:
                    AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles:
                    AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles:
                    AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              gridData: FlGridData(show: false),
              borderData: FlBorderData(show: false),
            ),
          ),
        ),
      );

  // ────────────────────────────────────────────────
  Widget _buildTxn(IconData icon, String title, String category, String amount,
      String date, BuildContext context) {
    final bool isDebit = amount.startsWith('-');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.lightIconBlue,
            child: Icon(icon, color: AppColors.iconBlue, size: 22),
          ),
          const SizedBox(width: 14),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, fontSize: 14)),
              Text(date,
                  style:
                      const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  color: isDebit ? AppColors.errorRed : AppColors.successGreen,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              Text(category,
                  style:
                      const TextStyle(fontSize: 12, color: Colors.grey)),
              const SizedBox(height: 8),

              // ✅ Correct buttons (separate, not nested)
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => DailyAnalysisPage()),
                  );
                },
                child: const Text("Daily"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => WeeklyAnalysisPage()),
                  );
                },
                child: const Text("Weekly"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MonthlyAnalysisPage()),
                  );
                },
                child: const Text("Monthly"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => YearlyAnalysisPage()),
                  );
                },
                child: const Text("Yearly"),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class WeeklyAnalysisPage extends StatelessWidget {
  const WeeklyAnalysisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const AnalysisScaffold(
      title: 'Weekly',
      xLabels: ['1st', '2nd', '3rd', '4th'],
      income: '\$4,320.00',
      expense: '-\$1,187.40',
    );
  }
}