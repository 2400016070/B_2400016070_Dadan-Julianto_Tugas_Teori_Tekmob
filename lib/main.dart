import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const ReminderApp());
}

class ReminderApp extends StatelessWidget {
  const ReminderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reminder Tugas',
      
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      
      home: const HomeScreen(), 
    );
  }
}