import 'package:flutter/material.dart';
import 'screens/onboarding_screen.dart';

void main() {
  runApp(const LoginApp());
}

class LoginApp extends StatelessWidget {
  const LoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E3033),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'BIZ UDPGothic',
      ),
      home: const OnboardingScreen(),
    );
  }
}
