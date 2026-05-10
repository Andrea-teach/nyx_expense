import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class NyxBottomNav extends StatelessWidget {
  final int currentIndex;

  const NyxBottomNav({super.key, required this.currentIndex});

  void _onTap(BuildContext context, int index) {
    final routes = ['/home', '/statistics', '/add-expense', '/expenses', '/profile'];
    if (index == currentIndex) return;
    Navigator.pushReplacementNamed(context, routes[index]);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border(top: BorderSide(color: AppTheme.divider, width: 1)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(icon: Icons.home_rounded, index: 0, currentIndex: currentIndex, onTap: (i) => _onTap(context, i)),
              _NavItem(icon: Icons.bar_chart_rounded, index: 1, currentIndex: currentIndex, onTap: (i) => _onTap(context, i)),
              _AddButton(onTap: () => _onTap(context, 2)),
              _NavItem(icon: Icons.receipt_long_rounded, index: 3, currentIndex: currentIndex, onTap: (i) => _onTap(context, i)),
              _NavItem(icon: Icons.person_rounded, index: 4, currentIndex: currentIndex, onTap: (i) => _onTap(context, i)),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final int index;
  final int currentIndex;
  final Function(int) onTap;

  const _NavItem({
    required this.icon,
    required this.index,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isActive = index == currentIndex;
    return GestureDetector(
      onTap: () => onTap(index),
      child: Container(
        padding: const EdgeInsets.all(10),
        child: Icon(
          icon,
          color: isActive ? AppTheme.accent : AppTheme.textHint,
          size: 26,
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  final VoidCallback onTap;

  const _AddButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppTheme.purple, AppTheme.purpleLight],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppTheme.purple.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
    );
  }
}