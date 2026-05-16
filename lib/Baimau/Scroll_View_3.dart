// Bài mẫu cuôn ngang
import 'package:flutter/material.dart';

void main() => runApp(const MyListApp());

class MyListApp extends StatelessWidget {
  const MyListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HorizontalScrollScreen(),
    );
  }
}

class HorizontalScrollScreen extends StatefulWidget {
  const HorizontalScrollScreen({super.key});

  @override
  State<HorizontalScrollScreen> createState() => _HorizontalScrollScreenState();
}

class _HorizontalScrollScreenState extends State<HorizontalScrollScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ví dụ Cuộn Ngang'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Danh mục nổi bật',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          // Bước 1: Giới hạn chiều cao cho danh sách cuộn ngang
          SizedBox(
            height: 150, // Chiều cao của khu vực cuộn
            child: ListView.builder(
              // Bước 2: Chỉ định hướng cuộn là nằm ngang
              scrollDirection: Axis.horizontal,
              itemCount: 10, // Số lượng mục
              itemBuilder: (context, index) {
                return Container(
                  // Bước 3: Chỉ định chiều rộng cho từng mục thay vì chiều cao
                  width: 120,
                  margin: const EdgeInsets.only(
                    left: 16.0,
                  ), // Khoảng cách giữa các mục
                  decoration: BoxDecoration(
                    color: Colors.orangeAccent,
                    borderRadius: BorderRadius.circular(15), // Bo góc cho đẹp
                  ),
                  child: Center(
                    child: Text(
                      'Mục ${index + 1}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
