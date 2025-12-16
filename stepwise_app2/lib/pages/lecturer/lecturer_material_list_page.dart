import 'package:flutter/material.dart';

class LecturerMaterialListPage extends StatelessWidget {
  const LecturerMaterialListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Uploaded Materials")),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.play_circle),
            title: Text("Zapin Basic Step"),
            subtitle: Text("Uploaded on 12/12/2025"),
          ),
          ListTile(
            leading: Icon(Icons.play_circle),
            title: Text("Hand Movement"),
            subtitle: Text("Uploaded on 10/12/2025"),
          ),
        ],
      ),
    );
  }
}
