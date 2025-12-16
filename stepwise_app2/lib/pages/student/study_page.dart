import 'package:flutter/material.dart';

class StudyPage extends StatelessWidget {
  const StudyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Study Dance")),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: Icon(Icons.play_circle),
            title: Text("Zapin Basic Step"),
            subtitle: Text("Uploaded by Lecturer"),
          ),
          ListTile(
            leading: Icon(Icons.play_circle),
            title: Text("Hand Movement Technique"),
            subtitle: Text("Uploaded by Lecturer"),
          ),
        ],
      ),
    );
  }
}
