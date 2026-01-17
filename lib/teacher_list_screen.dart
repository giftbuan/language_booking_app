import 'package:flutter/material.dart';

class TeacherListScreen extends StatelessWidget {
  // Our hardcoded data (will be replaced by a database later)
  final List<Map<String, String>> teachers = [
    {"name": "Teacher Alice", "rate": "\$25/hr", "flag": "🇺🇸"},
    {"name": "Teacher Bruno", "rate": "\$30/hr", "flag": "🇧🇷"},
    {"name": "Teacher Clara", "rate": "\$22/hr", "flag": "🇵🇭"},
  ];

  TeacherListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book a Language Teacher"),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: teachers.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 5,
            child: ListTile(
              leading: Text(teachers[index]['flag']!, style: const TextStyle(fontSize: 40)),
              title: Text(teachers[index]['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text("Expert English Tutor"),
              trailing: Text(teachers[index]['rate']!, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
            ),
          );
        },
      ),
    );
  }
}