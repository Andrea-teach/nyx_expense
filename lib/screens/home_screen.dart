import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart'; // Added for Auth
import 'package:firebase_database/firebase_database.dart'; // Added for Database
import '../state/finance_state.dart';
import '../theme/app_theme.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/app_drawer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    // 1. Listen to the FinanceState
    final financeState = Provider.of<FinanceState>(context);
    // Get the current user UID
    final User? user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      key: _scaffoldKey,
      drawer: const AppDrawer(),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A0A3E), AppTheme.background],
            stops: [0.0, 0.4],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // App Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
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
                    const SizedBox(width: 16),
                    // --- ADDED DYNAMIC GREETING ---
                    StreamBuilder(
                      stream: FirebaseDatabase.instance.ref("users/${user?.uid}").onValue,
                      builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
                        String displayName = "User"; // Fallback name

                        if (snapshot.hasData && snapshot.data!.snapshot.value != null) {
                          final data = Map<dynamic, dynamic>.from(
                              snapshot.data!.snapshot.value as Map);
                          displayName = data['full_name'] ?? "User";
                        }

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Home',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              'Hey, $displayName',
                              style: GoogleFonts.poppins(
                                color: AppTheme.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    // --- END OF DYNAMIC GREETING ---
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    children: [
                      // Balance Card
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [AppTheme.purple, Color(0xFF9B40F0)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.purple.withOpacity(0.4),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              'My Balance',
                              style: GoogleFonts.poppins(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 8),
                            // 2. Display dynamic balance from Provider
                            Text(
                              'RM ${financeState.balance.toStringAsFixed(2)}',
                              style: GoogleFonts.poppins(
                                color: Colors.white,
                                fontSize: 34,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Bill Payments
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Bill Payments',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.pushNamed(context, '/add-expense'),
                            child: Text(
                              'See All',
                              style: GoogleFonts.poppins(
                                  color: AppTheme.accent, fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _QuickAction(
                              icon: Icons.electrical_services_rounded,
                              label: 'Electric',
                              onTap: () => Navigator.pushNamed(context, '/add-expense')),
                          _QuickAction(
                              icon: Icons.water_drop_rounded,
                              label: 'Water',
                              onTap: () => Navigator.pushNamed(context, '/add-expense')),
                          _QuickAction(
                              icon: Icons.wifi_rounded,
                              label: 'Internet',
                              onTap: () => Navigator.pushNamed(context, '/add-expense')),
                          _QuickAction(
                              icon: Icons.phone_android_rounded,
                              label: 'Phone',
                              onTap: () => Navigator.pushNamed(context, '/add-expense')),
                        ],
                      ),
                      const SizedBox(height: 28),

                      // Expenses
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Expenses',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Navigator.pushNamed(context, '/expenses'),
                            child: Text(
                              'See All',
                              style: GoogleFonts.poppins(
                                  color: AppTheme.accent, fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _ExpenseItem(
                          icon: Icons.shopping_bag_rounded,
                          category: 'Shopping',
                          date: '03 Oct 2022',
                          amount: '-RM0.00',
                          isNeg: true,
                          onTap: () => Navigator.pushNamed(context, '/expenses')),
                      _ExpenseItem(
                          icon: Icons.restaurant_rounded,
                          category: 'Food',
                          date: '03 Oct 2022',
                          amount: '-RM0.00',
                          isNeg: true,
                          onTap: () => Navigator.pushNamed(context, '/expenses')),
                      _ExpenseItem(
                          icon: Icons.school_rounded,
                          category: 'Education',
                          date: '6 Mar 2022',
                          amount: '-RM0.00',
                          isNeg: true,
                          onTap: () => Navigator.pushNamed(context, '/expenses')),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const NyxBottomNav(currentIndex: 0),
    );
  }
}

class _QuickAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickAction(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: AppTheme.card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.divider),
            ),
            child: Icon(icon, color: AppTheme.accent, size: 26),
          ),
          const SizedBox(height: 8),
          Text(label,
              style: GoogleFonts.poppins(
                  color: AppTheme.textSecondary, fontSize: 12)),
        ],
      ),
    );
  }
}

class _ExpenseItem extends StatelessWidget {
  final IconData icon;
  final String category;
  final String date;
  final String amount;
  final bool isNeg;
  final VoidCallback onTap;

  const _ExpenseItem({
    required this.icon,
    required this.category,
    required this.date,
    required this.amount,
    required this.isNeg,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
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
              child: Icon(icon, color: AppTheme.accent, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(category,
                      style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600)),
                  Text(date,
                      style: GoogleFonts.poppins(
                          color: AppTheme.textHint, fontSize: 12)),
                ],
              ),
            ),
            Text(
              amount,
              style: GoogleFonts.poppins(
                color: isNeg ? AppTheme.red : AppTheme.green,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}