import 'package:flutter/material.dart';
import 'home_screen.dart';

void main() {
  runApp(const FoodExplorerApp());
}

class FoodExplorerApp extends StatelessWidget {
  const FoodExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Food Explorer',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFFF7043),
        scaffoldBackgroundColor: const Color(0xFFFFF8F3),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}