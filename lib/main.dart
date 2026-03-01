import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// Import your other files here
import 'providers/user_provider.dart';
import 'screens/auth/login_screen.dart';
import 'screens/student/student_dashboard.dart';
import 'screens/admin/admin_scanner.dart';
import 'screens/student/redemption_page.dart';
import 'screens/student/history_page.dart';

void main() {
  runApp(
    // This makes the UserProvider available to the WHOLE app
    ChangeNotifierProvider(
      create: (context) => UserProvider(),
      child: const ECOHATApp(),
    ),
  );
}

class ECOHATApp extends StatelessWidget {
  const ECOHATApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ECHOHAT App',
      theme: ThemeData(primarySwatch: Colors.green),
      // Define the starting screen
      initialRoute: '/',
      routes: {
        '/': (context) => LoginScreen(),
        '/student': (context) => const StudentDashboard(),
        '/admin': (context) => const AdminScanner(),
        '/redemption': (context) => RedemptionPage(), // Use it here to clear the warning
        '/history': (context) => const HistoryPage(),
      },
    );
  }
}