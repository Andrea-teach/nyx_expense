import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart'; // Added this
import 'state/finance_state.dart'; // Added this
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'screens/expenses_screen.dart';
import 'screens/add_expense_screen.dart';
import 'screens/statistics_screen.dart';
import 'screens/profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  // Wrap the app in MultiProvider to fix the error in image_740732.jpg
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FinanceState()),
      ],
      child: const NyxApp(),
    ),
  );
}

class NyxApp extends StatelessWidget {
  const NyxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NYX Finance',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(),
        '/expenses': (context) => const ExpensesScreen(),
        '/add-expense': (context) => const AddExpenseScreen(),
        '/statistics': (context) => const StatisticsScreen(),
        '/profile': (context) => ProfileScreen(),
      },
    );
  }
}