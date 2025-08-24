import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
class HelpScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        backgroundColor: const Color.fromARGB(255, 68, 177, 255),
        color:  const Color.fromARGB(255, 74, 68, 255),
        items: const [
          Icon(Icons.home, color: Colors.white),
          Icon(Icons.analytics, color: Colors.white),
          Icon(Icons.compare_arrows, color: Colors.white),
          Icon(Icons.layers, color: Colors.white),
          Icon(Icons.person, color: Colors.white),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          color: Color(0xFFF8F9FA),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: Color(0xFF2E3A59)),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Expanded(
                      child: Text(
                        'Help & FAQS',
                        style: TextStyle(
                          color: Color(0xFF2E3A59),
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.blue[100],
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.person,
                        color: Colors.blue[700],
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Content
              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'How Can We Help You?',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2E3A59),
                        ),
                      ),
                      SizedBox(height: 20),
                      
                      // Action Buttons Row 1
                      Row(
                        children: [
                          Expanded(
                            child: _buildActionButton('FAQ'),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: _buildActionButton('Contact Us'),
                          ),
                        ],
                      ),
                      SizedBox(height: 16),
                      
                      // Action Buttons Row 2
                      Row(
                        children: [
                          Expanded(
                            child: _buildActionButton('General'),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: _buildActionButton('Account'),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: _buildActionButton('Services'),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      
                      // Search Bar
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 20,
                              offset: Offset(0, 10),
                            ),
                          ],
                        ),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search',
                            hintStyle: TextStyle(color: Colors.grey[500]),
                            border: InputBorder.none,
                            prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                      
                      // FAQ Items
                      _buildFAQItem('How to use FinWise?'),
                      _buildFAQItem('How much does it cost to use FinWise?'),
                      _buildFAQItem('How to contact support?'),
                      _buildFAQItem('How can I reset my password if I forget it?'),
                      _buildFAQItem('Are there any privacy or data security\nmeasures in place?'),
                      _buildFAQItem('Can I customize settings within the\napplication?'),
                      _buildFAQItem('How can I delete my account?'),
                      _buildFAQItem('How do I access my expense history?'),
                      _buildFAQItem('Can I use the app offline?'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionButton(String title) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.blue[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.blue[700],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildFAQItem(String question) {
    return Container(
      margin: EdgeInsets.only(bottom: 12),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              question,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF2E3A59),
              ),
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down,
            color: Colors.grey[400],
          ),
        ],
      ),
    );
  }
}