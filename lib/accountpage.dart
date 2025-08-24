import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // ✅ Safe Material 3 colors with fallback
    final Color primaryColor = Theme.of(context).colorScheme.primary;
    final Color backgroundColor = Theme.of(context).colorScheme.background;
    final Color surfaceColor =
        Theme.of(context).colorScheme.surface; // Safe in M3
    final Color onSurfaceColor = Theme.of(context).colorScheme.onSurface;
    final Color secondaryColor = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        backgroundColor: backgroundColor,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: onSurfaceColor),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: Text(
          'Account Balance',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: onSurfaceColor,
              ),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Icon(Icons.notifications_none, color: onSurfaceColor),
          ),
        ],
      ),

      // ✅ Curved Navigation Bar
      bottomNavigationBar: CurvedNavigationBar(
        index: _selectedIndex,
        backgroundColor: Colors.transparent,
         color:  const Color.fromARGB(255, 74, 68, 255),
        buttonBackgroundColor: Colors.white,
        animationDuration: const Duration(milliseconds: 300),
        items: const [
          Icon(Icons.home, color: Colors.white),
          Icon(Icons.analytics, color: Colors.white),
          Icon(Icons.compare_arrows, color: Colors.white),
          Icon(Icons.layers, color: Colors.white),
          Icon(Icons.person, color: Colors.white),
        ],
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 💰 Balance Card
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: primaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text('Total Balance',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: Colors.white70,
                                    )),
                            Text('\$7,783.00',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(color: Colors.white)),
                          ],
                        ),
                        Container(
                          height: 60,
                          width: 1,
                          color: Colors.white30,
                        ),
                        Column(
                          children: [
                            Text('Total Expense',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: Colors.white70,
                                    )),
                            Text('-\$1,187.40',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(color: Colors.white)),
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
                                ?.copyWith(color: Colors.white)),
                        Text('\$20,000.00',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: Colors.white)),
                      ],
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: 0.3,
                        backgroundColor: Colors.white30,
                        valueColor:
                            AlwaysStoppedAnimation<Color>(Colors.white),
                        minHeight: 8,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '30% Of Your Expenses, Looks Good.',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.white70,
                          ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // 💸 Income & Expense Cards
              Row(
                children: [
                  Expanded(
                    child: _buildAmountCard(
                      context,
                      icon: Icons.arrow_upward,
                      title: 'Income',
                      amount: '\$4,000.00',
                      isIncome: true,
                      secondaryColor: secondaryColor,
                      surfaceColor: surfaceColor,
                      onSurfaceColor: onSurfaceColor,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildAmountCard(
                      context,
                      icon: Icons.arrow_downward,
                      title: 'Expense',
                      amount: '\$1,187.40',
                      isIncome: false,
                      secondaryColor: secondaryColor,
                      surfaceColor: surfaceColor,
                      onSurfaceColor: onSurfaceColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ✅ Helper method for Amount Cards
  Widget _buildAmountCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String amount,
    required bool isIncome,
    required Color secondaryColor,
    required Color surfaceColor,
    required Color onSurfaceColor,
  }) {
    final Color amountColor = isIncome ? secondaryColor : Colors.redAccent;

    return Card(
      color: surfaceColor,
      elevation: 2,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: secondaryColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: secondaryColor),
            ),
            const SizedBox(height: 10),
            Text(title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: onSurfaceColor.withOpacity(0.7),
                    )),
            const SizedBox(height: 5),
            Text(amount,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: amountColor,
                    )),
          ],
        ),
      ),
    );
  }
}