import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_application_3/custom_navbar.dart';

// AppColors class to match AnalysisScaffold styling
class AppColors {
  static const Color primaryBlue = Color.fromARGB(255, 68, 177, 255);
  static const Color textWhite = Colors.white;
  static const Color cardBackground = Colors.white;
  static const Color chartBackground = Color(0xFFF5F5F5); // Light grey
  static const Color successGreen = Colors.green;
  static const Color errorRed = Colors.redAccent;
  static const Color iconBlue = Color.fromARGB(255, 74, 68, 255);
  static const Color lightIconBlue = Color.fromARGB(100, 74, 68, 255);
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedTabIndex = 0; // For Daily/Weekly/Monthly/Yearly tabs

  // Sample transaction data (TODO: Replace with a dynamic data source like SQLite, Hive, or Firebase)
  final List<Map<String, dynamic>> transactions = [
    {
      'icon': Icons.account_balance_wallet,
      'title': 'Salary',
      'date': '18:27 - April 30',
      'category': 'Monthly',
      'amount': '\$4,000.00',
      'isExpense': false,
    },
    {
      'icon': Icons.shopping_bag,
      'title': 'Groceries',
      'date': '17:00 - April 24',
      'category': 'Weekly',
      'amount': '-\$100.00',
      'isExpense': true,
    },
    {
      'icon': Icons.home,
      'title': 'Rent',
      'date': '8:30 - April 15',
      'category': 'Monthly',
      'amount': '-\$674.40',
      'isExpense': true,
    },
    {
      'icon': Icons.savings,
      'title': 'Annual Bonus',
      'date': '10:00 - March 1',
      'category': 'Yearly',
      'amount': '\$5,000.00',
      'isExpense': false,
    },
  ];

  // Get dynamic greeting based on time of day
  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  // Filter transactions based on selected tab
  List<Map<String, dynamic>> _filterTransactions() {
    return transactions.where((transaction) {
      if (_selectedTabIndex == 0) return true; // Daily: Show all
      if (_selectedTabIndex == 1) return transaction['category'] == 'Weekly';
      if (_selectedTabIndex == 2) return transaction['category'] == 'Monthly';
      if (_selectedTabIndex == 3) return transaction['category'] == 'Yearly';
      return false;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Theme.of(context).colorScheme.primary;
    final Color backgroundColor = Theme.of(context).colorScheme.background;
    final Color surfaceColor = Theme.of(context).colorScheme.surface;
    final Color onSurfaceColor = Theme.of(context).colorScheme.onSurface;

    final filteredTransactions = _filterTransactions();

    return Scaffold(
      bottomNavigationBar: CustomNavBar(initialIndex: 0),
      backgroundColor: backgroundColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: backgroundColor,
            expandedHeight: 250.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hi, Welcome Back',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(
                                      color: onSurfaceColor,
                                    ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _getGreeting(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: onSurfaceColor.withOpacity(0.7),
                                    ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Icon(Icons.lightbulb_outline,
                                  color: onSurfaceColor,
                                  semanticLabel: 'Insights'),
                              const SizedBox(width: 16),
                              Icon(Icons.notifications_none,
                                  color: onSurfaceColor,
                                  semanticLabel: 'Notifications'),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              Text(
                                'Total Balance',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: onSurfaceColor.withOpacity(0.7),
                                    ),
                              ),
                              Text(
                                '\$7,783.00',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(
                                      color: onSurfaceColor,
                                    ),
                              ),
                            ],
                          ),
                          Container(
                            height: 60,
                            width: 1,
                            color: onSurfaceColor.withOpacity(0.3),
                            margin: const EdgeInsets.symmetric(horizontal: 10),
                          ),
                          Column(
                            children: [
                              Text(
                                'Total Expense',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: onSurfaceColor.withOpacity(0.7),
                                    ),
                              ),
                              Text(
                                '-\$1,187.40',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(
                                      color: onSurfaceColor,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('30%',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: onSurfaceColor)),
                          Text('\$20,000.00',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: onSurfaceColor)),
                        ],
                      ),
                      Semantics(
                        label: 'Expense progress: 30%',
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: 0.3,
                            backgroundColor: onSurfaceColor.withOpacity(0.3),
                            valueColor:
                                AlwaysStoppedAnimation<Color>(onSurfaceColor),
                            minHeight: 8,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '30% Of Your Expenses, Looks Good.',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(
                              color: onSurfaceColor.withOpacity(0.7),
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildListDelegate(
              [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _buildInfoCard(
                              context,
                              icon: Icons.directions_car_filled,
                              title: 'Savings\nOn Goals',
                              value: '4,000.00',
                              isRevenue: true,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: _buildInfoCard(
                              context,
                              icon: Icons.restaurant_menu,
                              title: 'Food Last Week',
                              value: '-100.00',
                              isRevenue: false,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Container(
                        decoration: BoxDecoration(
                          color: surfaceColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildTabButton('Daily', 0),
                            _buildTabButton('Weekly', 1),
                            _buildTabButton('Monthly', 2),
                            _buildTabButton('Yearly', 3),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      if (filteredTransactions.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16.0),
                          child: Text(
                            'No transactions for this period.',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: onSurfaceColor.withOpacity(0.7),
                                ),
                          ),
                        )
                      else
                        ...filteredTransactions.map((transaction) =>
                            _buildTransactionItem(
                              context,
                              icon: transaction['icon'],
                              title: transaction['title'],
                              date: transaction['date'],
                              category: transaction['category'],
                              amount: transaction['amount'],
                              isExpense: transaction['isExpense'],
                            )),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context,
      {required IconData icon,
      required String title,
      required String value,
      required bool isRevenue}) {
    final Color surfaceColor = Theme.of(context).colorScheme.surface;
    final Color onSurfaceColor = Theme.of(context).colorScheme.onSurface;
    final Color valueColor = isRevenue
        ? Theme.of(context).colorScheme.secondary
        : Colors.redAccent;

    return Card(
      color: surfaceColor,
      elevation: 0,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon,
                  color: Theme.of(context).colorScheme.primary,
                  semanticLabel: title),
            ),
            const SizedBox(height: 10),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: onSurfaceColor.withOpacity(0.7),
                  ),
            ),
            const SizedBox(height: 5),
            Text(
              '\$$value',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: valueColor,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabButton(String text, int index) {
    final Color primaryColor = Theme.of(context).colorScheme.primary;
    final Color onSurfaceColor = Theme.of(context).colorScheme.onSurface;

    return Expanded(
      child: Semantics(
        label: text,
        child: InkWell(
          onTap: () {
            setState(() {
              _selectedTabIndex = index;
            });
          },
          borderRadius: BorderRadius.circular(10),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: _selectedTabIndex == index
                  ? primaryColor
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                text,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: _selectedTabIndex == index
                          ? onSurfaceColor
                          : onSurfaceColor.withOpacity(0.7),
                    ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTransactionItem(BuildContext context,
      {required IconData icon,
      required String title,
      required String date,
      required String category,
      required String amount,
      required bool isExpense}) {
    final Color surfaceColor = Theme.of(context).colorScheme.surface;
    final Color onSurfaceColor = Theme.of(context).colorScheme.onSurface;
    final Color amountColor = isExpense
        ? Colors.redAccent
        : Theme.of(context).colorScheme.secondary;

    return Card(
      color: surfaceColor,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon,
                  color: Theme.of(context).colorScheme.primary,
                  semanticLabel: title),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: onSurfaceColor,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: onSurfaceColor.withOpacity(0.6),
                        ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  category,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: onSurfaceColor.withOpacity(0.6),
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  amount,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: amountColor,
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TransactionPage extends StatelessWidget {
  const TransactionPage({super.key});

  // Sample transaction data (TODO: Replace with a dynamic data source like SQLite, Hive, or Firebase)
  static const List<Map<String, dynamic>> transactions = [
    {
      'icon': Icons.account_balance_wallet,
      'title': 'Salary',
      'date': '18:27 - April 30',
      'category': 'Monthly',
      'amount': '\$4,000.00',
      'isExpense': false,
    },
    {
      'icon': Icons.shopping_bag,
      'title': 'Groceries',
      'date': '17:00 - April 24',
      'category': 'Weekly',
      'amount': '-\$100.00',
      'isExpense': true,
    },
    {
      'icon': Icons.home,
      'title': 'Rent',
      'date': '8:30 - April 15',
      'category': 'Monthly',
      'amount': '-\$674.40',
      'isExpense': true,
    },
    {
      'icon': Icons.savings,
      'title': 'Annual Bonus',
      'date': '10:00 - March 1',
      'category': 'Yearly',
      'amount': '\$5,000.00',
      'isExpense': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final Color surfaceColor = Theme.of(context).colorScheme.surface;
    final Color onSurfaceColor = Theme.of(context).colorScheme.onSurface;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: transactions.length,
        itemBuilder: (context, index) {
          final transaction = transactions[index];
          return _buildTransactionItem(
            context,
            icon: transaction['icon'],
            title: transaction['title'],
            date: transaction['date'],
            category: transaction['category'],
            amount: transaction['amount'],
            isExpense: transaction['isExpense'],
          );
        },
      ),
    );
  }

  Widget _buildTransactionItem(BuildContext context,
      {required IconData icon,
      required String title,
      required String date,
      required String category,
      required String amount,
      required bool isExpense}) {
    final Color surfaceColor = Theme.of(context).colorScheme.surface;
    final Color onSurfaceColor = Theme.of(context).colorScheme.onSurface;
    final Color amountColor = isExpense
        ? Colors.redAccent
        : Theme.of(context).colorScheme.secondary;

    return Card(
      color: surfaceColor,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon,
                  color: Theme.of(context).colorScheme.primary,
                  semanticLabel: title),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: onSurfaceColor,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: onSurfaceColor.withOpacity(0.6),
                        ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  category,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: onSurfaceColor.withOpacity(0.6),
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  amount,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: amountColor,
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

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
      bottomNavigationBar: CustomNavBar(initialIndex: 0,),
      backgroundColor: AppColors.primaryBlue,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.primaryBlue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textWhite),
          onPressed: () => Navigator.pop(context),
          tooltip: 'Back',
        ),
        title: const Text(
          'Quick Analysis',
          style: TextStyle(
            color: AppColors.textWhite,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: const [
          Icon(Icons.notifications_none_outlined,
              color: AppColors.textWhite, semanticLabel: 'Notifications'),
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

  Widget _headerCard() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Column(
              children: const [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.textWhite,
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
              children: [
                const Text('Revenue Last Week',
                    style: TextStyle(fontSize: 12, color: AppColors.textWhite)),
                const SizedBox(height: 4),
                Text(income,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textWhite)),
                const SizedBox(height: 8),
                const Text('Expense Last Week',
                    style: TextStyle(fontSize: 12, color: AppColors.textWhite)),
                Text(expense,
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textWhite)),
              ],
            ),
          ],
        ),
      );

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
                    '\$4,000.00', '18:27 · Apr 30'),
                _buildTxn(Icons.shopping_cart_outlined, 'Groceries', 'Pantry',
                    '-\$100.00', '17:00 · Apr 24'),
                _buildTxn(Icons.home_outlined, 'Rent', 'House', '-\$674.40',
                    '08:30 · Apr 15'),
              ],
            ),
          ),
        ),
      );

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
                leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles:
                    AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              gridData: FlGridData(show: false),
              borderData: FlBorderData(show: false),
            ),
          ),
        ),
      );

  Widget _buildTxn(IconData icon, String title, String category, String amount,
      String date) {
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
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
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
                  style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}