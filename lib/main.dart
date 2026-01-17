import 'package:flutter/material.dart';
import 'teacher_list_screen.dart';

void main() {
  runApp(const BookingSystem());
}

class BookingSystem extends StatelessWidget {
  const BookingSystem({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TeacherListScreen(),
    );
  }
}

