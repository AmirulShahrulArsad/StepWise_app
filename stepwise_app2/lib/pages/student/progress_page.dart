import 'package:flutter/material.dart';

class ProgressPage extends StatelessWidget {
  const ProgressPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Progress & Feedback")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            ListTile(
              title: Text("Zapin Basic Step"),
              subtitle: Text("Accuracy: 82%"),
              trailing: Icon(Icons.check_circle, color: Colors.green),
            ),
            ListTile(
              title: Text("Hand Technique"),
              subtitle: Text("Accuracy: 65%"),
              trailing: Icon(Icons.warning, color: Colors.orange),
            ),
          ],
        ),
      ),
    );
  }
}
