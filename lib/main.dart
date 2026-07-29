// Dart

// Packages
import 'package:flutter/material.dart';

// Local
import 'screens/calendar.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: CalendarMonthView(),
        ),
      ),
    );
  }
}
