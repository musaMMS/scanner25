import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:scanner25/screens/ShareTap_screen.dart';
import 'widget/color/AppTheme.dart';
import 'widget/color/AppColors.dart';
import 'screens/scan_screen.dart';
import 'screens/folder_screen.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyCMkrIwHfj-CzruT8B7PrdcQHz18II98RI",
      appId: "1:243762982484:android:41f94726d3f9a3164247c1",
      messagingSenderId: "",
      projectId: "scanner-722c3",
    ),
  );
  runApp(const MyApp()); // 🔹
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainScreen(), // ✅ এখানে থেকেই সব ট্যাব কন্ট্রোল হবে
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    ScanScreen(child: Text('data')),
    FolderScreen(child: Text('data')),
    Center(child: Text("📄 Files Screen", style: TextStyle(fontSize: 20))),
    ShareTab(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Meridian Scanner & Share"),
      ),
      body: Column(
        children: [
          // 🔹 AppBar er niche SVG Image
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              "assets/Meridian.jpg", // তোমার SVG path (file name এ space না রাখা ভালো)
              height: 120,
              fit: BoxFit.contain,
            ),
          ),

          // 🔹 Top Tabs
          Container(
            padding: const EdgeInsets.all(6),
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildTab(Icons.camera_alt, "Scan", 0),
                _buildTab(Icons.folder, "Folders", 1),
                _buildTab(Icons.insert_drive_file, "Files", 2),
                _buildTab(Icons.share, "Share", 3),
              ],
            ),
          ),

          // 🔹 Selected Screen
          Expanded(child: _screens[_selectedIndex]),
        ],
      ),
    );
  }

  Widget _buildTab(IconData icon, String text, int index) {
    bool isSelected = _selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: isSelected
          ? Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.blueStart, AppColors.blueEnd],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 18),
            const SizedBox(width: 6),
            Text(text, style: const TextStyle(color: Colors.white)),
          ],
        ),
      )
          : Column(
        children: [
          Icon(icon, color: Colors.grey),
          Text(text,
              style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}


