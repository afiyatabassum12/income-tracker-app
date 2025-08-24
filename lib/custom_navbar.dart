import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter_application_3/profile/profilescreen.dart';

import 'homepage.dart';

class CustomNavBar extends StatefulWidget {
  final int initialIndex;

  const CustomNavBar({super.key, this.initialIndex = 0});

  @override
  State<CustomNavBar> createState() => _CustomNavBarState();
}

class _CustomNavBarState extends State<CustomNavBar> {
  late int _selectedIndex;

  final Color primaryColor = const Color(0xFF689BDB);
  final Color backgroundColor = Colors.white;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  @override
  Widget build(BuildContext context) {
    return CurvedNavigationBar(
      backgroundColor: AppColors.primaryBlue,
      color: AppColors.iconBlue,
      index: _selectedIndex,
      items: const [
        Icon(Icons.home, semanticLabel: 'Home', color: Colors.white),
        Icon(Icons.analytics, semanticLabel: 'Analytics', color: Colors.white),
        Icon(Icons.compare_arrows, semanticLabel: 'Compare', color: Colors.white),
        Icon(Icons.person, semanticLabel: 'Profile', color: Colors.white),
      ],
      onTap: (index) {
        setState(() {
          _selectedIndex = index;
        });

        // Navigation for each index
        if (index == 0) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        } else if (index == 1) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => const AnalysisScaffold(
                title: 'Weekly',
                xLabels: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
                income: '\$4,000.00',
                expense: '-\$1,187.40',
              ),
            ),
          );
        } else if (index == 2) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const TransactionPage()),
          );
        } else if (index == 3) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => ProfileScreen()),
          );
        }
      },
    );
  }
}
