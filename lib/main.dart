import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const SomitiManagerApp());
}

class SomitiManagerApp extends StatelessWidget {
  const SomitiManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Somiti Manager',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}