
import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const HimformaApp());
}

class HimformaApp extends StatelessWidget {
  const HimformaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'HIMFORMA App',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF6F8FC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF102B50),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

