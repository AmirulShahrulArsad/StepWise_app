// lib/pages/lecturer/student_progress_page.dart
import 'package:flutter/material.dart';

class StudentProgressPage extends StatelessWidget {
  const StudentProgressPage({super.key});

  // Dummy data for demonstration
  final List<Map<String, dynamic>> students = const [
    {"name": "Alice", "progress": 80},
    {"name": "Bob", "progress": 50},
    {"name": "Charlie", "progress": 95},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Progress'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: students.length,
        itemBuilder: (context, index) {
          final student = students[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              title: Text(student['name']),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  LinearProgressIndicator(
                    value: (student['progress'] as int) / 100,
                    minHeight: 8,
                    backgroundColor: Colors.grey[200],
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 4),
                  Text("${student['progress']}% completed"),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
