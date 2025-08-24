import 'package:flutter/material.dart';
import 'package:flutter_application_3/custom_navbar.dart';

class TransactionPage extends StatelessWidget {
  const TransactionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomNavBar(initialIndex: 2,),
      backgroundColor: const Color(0xFF0066FF),
      body: SafeArea(
        child: Column(
          children: [
            // Top AppBar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
              child: Row(
                children: [
                  Icon(Icons.arrow_back, color: Colors.white, size: 28),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Transaction',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.2,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFEFF5F8),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Icon(Icons.notifications, color: const Color(0xFF0066FF), size: 22),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            // Top Balance Card
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF5F8),
                borderRadius: BorderRadius.circular(28),
              ),
              child: Column(
                children: const [
                  Text('Total Balance', style: TextStyle(fontSize: 18, color: Color(0xFF222B45), fontWeight: FontWeight.w500)),
                  SizedBox(height: 8),
                  Text(
                    '₹7,783.00',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF222B45), letterSpacing: 1.2),
                  ),
                  SizedBox(height: 6),
                  Text('Total Expense: ₹1,187.40', style: TextStyle(fontSize: 15, color: Color(0xFF8F9BB3), fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            const SizedBox(height: 18),
            // Balance + Expense + Progress Bar
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF5F8),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Total Balance', style: TextStyle(fontSize: 13, color: Color(0xFF8F9BB3))),
                            SizedBox(height: 2),
                            Text(' 247,783.00', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF222B45))),
                          ],
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 36,
                        color: const Color(0xFFEDF1F7),
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Total Expense', style: TextStyle(fontSize: 13, color: Color(0xFF8F9BB3))),
                            SizedBox(height: 2),
                            Text(' 241,187.40', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF222B45))),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: const Color(0xFF222B45),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Text('30%', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: LinearProgressIndicator(
                            value: 0.3,
                            backgroundColor: Color(0xFFD6E4FF),
                            color: Color(0xFF0066FF),
                            minHeight: 18,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(' 2420,000.00', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF8F9BB3), fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: const [
                      Icon(Icons.check_box, size: 18, color: Color(0xFF0066FF)),
                      SizedBox(width: 8),
                      Text("30% Of Your Expenses, Looks Good.", style: TextStyle(color: Color(0xFF0066FF), fontWeight: FontWeight.w600, fontSize: 14)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 18),
            // Transactions List
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(0),
                decoration: const BoxDecoration(
                  color: Color(0xFFEFF5F8),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
                ),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        buildMonthSection("April", [
                          buildTransactionTile(Icons.account_balance_wallet, 'Salary', 'Monthly', '18:27 - April 30', 4000.00, iconBg: Color(0xFFB2D2FF)),
                          buildTransactionTile(Icons.shopping_bag, 'Groceries', 'Pantry', '17:00 - April 24', -100.00, iconBg: Color(0xFFB2D2FF)),
                          buildTransactionTile(Icons.key, 'Rent', 'Rent', '8:30 - April 15', -674.40, iconBg: Color(0xFF0066FF)),
                          buildTransactionTile(Icons.directions_bus, 'Transport', 'Fuel', '9:30 - April 08', -4.13, iconBg: Color(0xFFB2D2FF)),
                        ]),
                        const SizedBox(height: 20),
                        buildMonthSection("March", [
                          buildTransactionTile(Icons.restaurant, 'Food', 'Dinner', '19:30 - March 31', -70.40, iconBg: Color(0xFFB2D2FF)),
                        ]),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            // Bottom Navigation Bar (static, disabled)
            IgnorePointer(
              ignoring: true,
              child: Container(
                height: 90,
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF0066FF),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Icon(Icons.home, color: Colors.white, size: 32),
                    Icon(Icons.bar_chart, color: Colors.white, size: 32),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFB2D2FF),
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Icon(Icons.swap_horiz, color: const Color(0xFF0066FF), size: 32),
                    ),
                    Icon(Icons.layers, color: Colors.white, size: 32),
                    Icon(Icons.person, color: Colors.white, size: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildMonthSection(String month, List<Widget> tiles) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(month, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 22, color: Color(0xFF222B45))),
        const SizedBox(height: 12),
        ...tiles,
      ],
    );
  }

  Widget buildTransactionTile(IconData icon, String title, String category, String time, double amount, {Color iconBg = const Color(0xFFB2D2FF)}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: iconBg,
            radius: 28,
            child: Icon(icon, color: iconBg == const Color(0xFF0066FF) ? Colors.white : const Color(0xFF0066FF), size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18, color: Color(0xFF222B45))),
                Text(time, style: const TextStyle(color: Color(0xFF8F9BB3), fontSize: 14)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(category, style: const TextStyle(color: Color(0xFF8F9BB3), fontSize: 15)),
              Text(
                (amount < 0 ? '-₹' : '₹') + amount.abs().toStringAsFixed(2),
                style: TextStyle(
                  color: amount < 0 ? const Color(0xFF0066FF) : const Color(0xFF009A49),
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}