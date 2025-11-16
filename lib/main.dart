import 'package:database/style/style.dart';
import 'package:flutter/material.dart';
import 'package:database/login.dart';
import 'package:database/home.dart';
import 'package:database/service/service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Login',
      theme: AppTheme.lightTheme,
      home: AuthService.isLoggedIn() ? const HomePage() : const Login(),
      routes: {
        '/login': (context) => const Login(),
        '/home': (context) => const HomePage(),
      },
    );
  }
}
