import 'package:flutter/material.dart';

class FinanceState extends ChangeNotifier {
  double _balance = 0.00; // Your initial starting balance

  double get balance => _balance;

  void addExpense(double amount) {
    _balance -= amount;
    // This tells all screens listening to this state to rebuild with the new balance
    notifyListeners();
  }
}