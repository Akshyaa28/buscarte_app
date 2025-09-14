// main.dart
import 'package:flutter/material.dart';
import 'welcome_screen.dart';

void main() {
  runApp(const BusCarteApp());
}

class BusCarteApp extends StatelessWidget {
  const BusCarteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BusCarte',
      theme: ThemeData(fontFamily: 'Roboto'),
      home: WelcomeScreen(), // <--- remove const here
    );
  }
}
