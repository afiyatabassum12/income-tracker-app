import 'package:flutter/material.dart';
import 'package:flutter_application_3/transactions/transactionpage.dart';


void main() {
  runApp(const IncomeTrackerApp());
}

class IncomeTrackerApp extends StatelessWidget {
  const IncomeTrackerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Income Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const TransactionPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Dashboard extends StatelessWidget {
  const Dashboard({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> stats = const [
    {
      'title': 'Total Balance',
      'value': '\$12,485.50',
      'change': '+8.2%',
      'icon': Icons.account_balance_wallet,
      'color': Colors.green,
      'bgColor': Color(0xFFE6F4EA),
    },
    {
      'title': 'Monthly Income',
      'value': '\$4,250.00',
      'change': '+12.5%',
      'icon': Icons.trending_up,
      'color': Colors.blue,
      'bgColor': Color(0xFFE6F0FA),
    },
    {
      'title': 'Monthly Expenses',
      'value': '\$2,890.75',
      'change': '+3.2%',
      'icon': Icons.trending_down,
      'color': Colors.red,
      'bgColor': Color(0xFFFDEAEA),
    },
    {
      'title': 'Savings Rate',
      'value': '32%',
      'change': '+5.1%',
      'icon': Icons.credit_card,
      'color': Colors.purple,
      'bgColor': Color(0xFFF3E8FD),
    },
  ];

  final List<Map<String, String>> recentTransactions = const [
    {'description': 'Salary Deposit', 'amount': '+\$4,250.00', 'date': '2024-01-15', 'category': 'Income'},
    {'description': 'Grocery Store', 'amount': '-\$85.32', 'date': '2024-01-14', 'category': 'Food'},
    {'description': 'Gas Station', 'amount': '-\$42.50', 'date': '2024-01-14', 'category': 'Transportation'},
    {'description': 'Freelance Project', 'amount': '+\$750.00', 'date': '2024-01-13', 'category': 'Income'},
    {'description': 'Netflix Subscription', 'amount': '-\$15.99', 'date': '2024-01-12', 'category': 'Entertainment'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text(
              "Welcome back! Here's your financial overview.",
              style: TextStyle(color: Colors.grey[700]),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2,
              ),
              itemCount: stats.length,
              itemBuilder: (context, index) {
                final stat = stats[index];
                final String change = stat['change'] as String;
                final bool isPositive = change.startsWith('+');
                final Color changeColor = isPositive ? Colors.green : Colors.red;
                final IconData changeIcon = isPositive ? Icons.trending_up : Icons.trending_down;
                return Card(
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(stat['title'] as String, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                            CircleAvatar(
                              backgroundColor: stat['bgColor'] as Color,
                              child: Icon(stat['icon'] as IconData, color: stat['color'] as Color, size: 16),
                              radius: 16,
                            )
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(stat['value'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(changeIcon, size: 14, color: changeColor),
                            const SizedBox(width: 4),
                            Text(change, style: TextStyle(color: changeColor, fontSize: 12)),
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            const Text('Recent Transactions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            ...recentTransactions.asMap().entries.map((entry) {
              final tx = entry.value;
              return Card(
                key: ValueKey('${tx['description']}_${tx['date']}'),
                child: ListTile(
                  title: Text(tx['description'] ?? ''),
                  subtitle: Text('${tx['date']} • ${tx['category']}'),
                  trailing: Text(
                    tx['amount'] ?? '',
                    style: TextStyle(
                      color: (tx['amount'] ?? '').startsWith('+') ? Colors.green : Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              children: const [
                QuickAction(icon: Icons.trending_up, title: 'Add Income', subtitle: 'Record new income', color: Colors.green),
                QuickAction(icon: Icons.trending_down, title: 'Add Expense', subtitle: 'Track your spending', color: Colors.red),
                QuickAction(icon: Icons.receipt, title: 'View Reports', subtitle: 'Analyze your finances', color: Colors.blue),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class QuickAction extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;

  const QuickAction({
    Key? key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () {
          // TODO: Implement quick action navigation or logic
        },
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: color, size: 28),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}