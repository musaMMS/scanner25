import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;

class ShareTab extends StatefulWidget {
  const ShareTab({super.key});

  @override
  State<ShareTab> createState() => _ShareTabState();
}

class _ShareTabState extends State<ShareTab> {
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ImagePicker _picker = ImagePicker();

  List<XFile> selectedFiles = [];
  TextEditingController messageController = TextEditingController();

  // Pick file (image/document) to share
  Future<void> _pickFile() async {
    XFile? file = await _picker.pickImage(source: ImageSource.gallery);
    if (file != null) {
      setState(() {
        selectedFiles.add(file);
      });
    }
  }

  // Upload and share files
  Future<void> _uploadAndShare() async {
    if (selectedFiles.isEmpty) return;

    List<String> urls = [];

    for (var file in selectedFiles) {
      File f = File(file.path);
      String fileName = path.basename(file.path);

      TaskSnapshot snapshot =
      await _storage.ref('shared_files/$fileName').putFile(f);
      String downloadUrl = await snapshot.ref.getDownloadURL();
      urls.add(downloadUrl);
    }

    // Save metadata to Firestore
    await _firestore.collection('shared_files').add({
      'files': urls,
      'message': messageController.text.trim(),
      'shared_at': Timestamp.now(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Files shared successfully!')),
    );

    setState(() {
      selectedFiles.clear();
      messageController.clear();
    });
  }

  // Generate share links (example)
  Future<void> _generateShareLink() async {
    if (selectedFiles.isEmpty) return;

    List<String> links = [];
    for (var file in selectedFiles) {
      String fileName = path.basename(file.path);
      String url = await _storage.ref('shared_files/$fileName').getDownloadURL();
      links.add(url);
    }

    // Display links (could also copy to clipboard)
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Share Links'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: links.map((e) => SelectableText(e)).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFDFFFEF), Color(0xFFF7F7FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Share with Employees",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 15),

            // Add Employee Button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              ),
              onPressed: _pickFile,
              icon: const Icon(Icons.person_add, color: Colors.white),
              label: const Text("Add Employee / File", style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),

            // Message Input
            const Text(
              "Message (Optional):",
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: messageController,
              decoration: InputDecoration(
                hintText: "Add a message for your employees...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),

            // Send Files Button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade300,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                minimumSize: const Size(double.infinity, 48),
              ),
              onPressed: _uploadAndShare,
              icon: const Icon(Icons.send, color: Colors.white),
              label: Text("Send Files (${selectedFiles.length})",
                  style: const TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 15),

            // Generate Share Link
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.grey),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                minimumSize: const Size(double.infinity, 48),
              ),
              onPressed: _generateShareLink,
              child: const Text("Generate Share Link", style: TextStyle(color: Colors.black87)),
            ),
          ],
        ),
      ),
    );
  }
}
