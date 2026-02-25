import 'package:flutter/material.dart';
import 'instagram.dart'; // Ini buat manggil file instagram.dart kamu

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InstagramApp(), // Memanggil UI Instagram yang baru
    );
  }
}