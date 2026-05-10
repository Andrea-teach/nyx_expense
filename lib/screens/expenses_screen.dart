import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import '../../widgets/bottom_nav.dart';
import '../../widgets/app_drawer.dart'; // Added this import

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  // Added GlobalKey to control the drawer
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  int _filterIndex = 0;
  final _filters = ['Today', 'Weekly', 'Monthly'];

  final _expenses = [
    {
      'icon': Icons.shopping_bag_rounded,
      'cat': 'Shopping',
      'date': 'Sep 05, 2022',
      'amount': '-RM0.00',
      'neg': true
    },
    {
      'icon': Icons.school_rounded,
      'cat': 'Education',
      'date': 'Sep 04, 2022',
      'amount': 'RM0.00',
      'neg': false
    },
    {
      'icon': Icons.restaurant_rounded,
      'cat': 'Food',
      'date': 'Sep 04, 2022',
      'amount': '-RM0.00',
      'neg': true
    },
    {
      'icon': Icons.restaurant_rounded,
      'cat': 'Food',
      'date': 'Sep 03, 2022',
      'amount': '-RM0.00',
      'neg': true
    },
    {
      'icon': Icons.shopping_bag_rounded,
      'cat': 'Shopping',
      'date': 'Sep 02, 2022',
      'amount': '-RM0.00',
      'neg': true
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey, // Assigned the key here
      drawer: const AppDrawer(), // Added the drawer here
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row Adjusted to Left-Side Menu
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start, // Align to left
                children: [
                  GestureDetector(
                    onTap: () => _scaffoldKey.currentState?.openDrawer(),
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppTheme.purple, width: 2),
                        gradient: const LinearGradient(
                          colors: [AppTheme.purple, AppTheme.purpleLight],
                        ),
                      ),
                      child: const Icon(Icons.menu,
                          color: Colors.white, size: 22),
                    ),
                  ),
                  const SizedBox(width: 16), // Space between menu and title
                  Text(
                    'Expenses',
                    style: GoogleFonts.poppins(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),

            // Total expenses card
            GestureDetector(
              onTap: () => Navigator.pushNamed(context, '/statistics'),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppTheme.purple, Color(0xFF9B40F0)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                        color: AppTheme.purple.withOpacity(0.4),
                        blurRadius: 16,
                        offset: const Offset(0, 6)),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('My Finance',
                            style: GoogleFonts.poppins(
                                color: Colors.white70, fontSize: 13)),
                        Text(
                          'RM0.00',
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        color: Colors.white, size: 18),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Filter tabs
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: List.generate(_filters.length, (i) {
                  final isActive = i == _filterIndex;
                  return GestureDetector(
                    onTap: () => setState(() => _filterIndex = i),
                    child: Container(
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 8),
                      decoration: BoxDecoration(
                        color: isActive ? AppTheme.purple : AppTheme.card,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _filters[i],
                        style: GoogleFonts.poppins(
                          color: isActive
                              ? Colors.white
                              : AppTheme.textSecondary,
                          fontSize: 13,
                          fontWeight: isActive
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),

            // Expense List
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: _expenses.length,
                itemBuilder: (ctx, i) {
                  final e = _expenses[i];
                  return GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/add-expense'),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.card,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                              color: AppTheme.purple.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(e['icon'] as IconData,
                                color: AppTheme.accent, size: 22),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(e['cat'] as String,
                                    style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600)),
                                Text(e['date'] as String,
                                    style: GoogleFonts.poppins(
                                        color: AppTheme.textHint,
                                        fontSize: 12)),
                              ],
                            ),
                          ),
                          Text(
                            e['amount'] as String,
                            style: GoogleFonts.poppins(
                              color: (e['neg'] as bool)
                                  ? AppTheme.red
                                  : AppTheme.green,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const NyxBottomNav(currentIndex: 3),
    );
  }
}