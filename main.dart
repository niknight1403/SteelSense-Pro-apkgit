
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(SteelSenseApp());
}

class SteelSenseApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Oche SteelSense Pro',
      theme: ThemeData.dark(),
      home: HomeScreen(),
    );
  }
}
