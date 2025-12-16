import 'package:flutter/material.dart';

class StudentSubmissionPage extends StatelessWidget {
  const StudentSubmissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Student Submissions")),
      body: const Center(
        child: Text(
          "Student dance submissions will appear here",
          style: TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
