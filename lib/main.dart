import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(BudgetraApp());
}

class BudgetraApp extends StatelessWidget {
  const BudgetraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Budgetra',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}