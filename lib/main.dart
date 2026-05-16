import 'package:flutter/material.dart';
// Import file BoNhotam.dart để main.dart có thể hiểu được CounterScreen
import 'package:app_02/DangNhap/TrangChu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ứng dụng 02',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Gọi màn hình CounterScreen từ file BoNhotam.dart thay vì gọi lại chính nó
      home: const LoginScreen(),
    );
  }
}
