import 'package:flutter/material.dart';
import 'home_screen.dart'; // Import file HomeScreen

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter To-Do List',
      debugShowCheckedModeBanner: false, // Menghilangkan banner "DEBUG"
      theme: ThemeData(
        primarySwatch: Colors.teal, // Memberi tema warna dasar
        useMaterial3: true,
      ),
      home: const HomeScreen(), // Menetapkan HomeScreen sebagai halaman utama
    );
  }
}