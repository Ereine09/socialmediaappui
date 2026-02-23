import 'package:flutter/material.dart';
import 'screens/dashboard.dart';

void main() {
  runApp(const DiscordNected());
}

class DiscordNected extends StatelessWidget {
  const DiscordNected({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DiscordNected',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        // Use a deeper Midnight Navy or a Rich Black instead of Discord Grey
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        primaryColor: const Color(0xFF10B981), // Use Emerald Green instead of Blurple
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFF10B981),
          secondary: const Color(0xFF3B82F6), // Blue accents
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}