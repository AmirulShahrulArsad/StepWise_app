import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class UploadMaterialPage extends StatefulWidget {
  const UploadMaterialPage({super.key});

  @override
  State<UploadMaterialPage> createState() => _UploadMaterialPageState();
}

class _UploadMaterialPageState extends State<UploadMaterialPage> {
  File? _videoFile;
  final _titleController = TextEditingController();

  Future<void> _pickVideo() async {
    final picker = ImagePicker();
    final video = await picker.pickVideo(source: ImageSource.gallery);
    if (video != null) {
      setState(() {
        _videoFile = File(video.path);
      });
    }
  }

  void _uploadMaterial() {
    if (_videoFile == null || _titleController.text.isEmpty) return;

    // NEXT STEP:
    // Upload to backend (Django / Firebase / S3)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Material uploaded successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload Dance Material")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: "Dance Title",
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _pickVideo,
              icon: const Icon(Icons.video_camera_back),
              label: const Text("Select Video"),
            ),
            const SizedBox(height: 16),
            if (_videoFile != null)
              Text("Selected: ${_videoFile!.path.split('/').last}"),
            const Spacer(),
            ElevatedButton(
              onPressed: _uploadMaterial,
              child: const Text("Upload"),
            ),
          ],
        ),
      ),
    );
  }
}
