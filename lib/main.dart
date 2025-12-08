import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart'; // Tambahkan import dashboard_screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pemrograman Mobile Lanjut', 
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(), 
        // Daftarkan route untuk DashboardScreen
        DashboardScreen.route: (context) => const DashboardScreen(), 
      },
    );
  }
}