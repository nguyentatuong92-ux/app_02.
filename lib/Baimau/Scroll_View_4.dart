import 'package:flutter/material.dart';

void main() => runApp(const ComplexScrollApp());

class ComplexScrollApp extends StatelessWidget {
  const ComplexScrollApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CombinedScrollScreen(),
    );
  }
}

class CombinedScrollScreen extends StatelessWidget {
  const CombinedScrollScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kết hợp Cuộn Dọc & Ngang'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      // BƯỚC 1: Cuộn dọc cho toàn bộ trang
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Một banner tĩnh ở trên cùng
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.blueGrey,
              alignment: Alignment.center,
              child: const Text(
                'BANNER QUẢNG CÁO',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20), // Khoảng cách
            // Tiêu đề cho danh sách cuộn ngang 1
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Phim Nổi Bật',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),

            // BƯỚC 2: Chèn danh sách cuộn ngang thứ nhất
            SizedBox(
              height: 160, // Bắt buộc phải có chiều cao cho cuộn ngang
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Container(
                    width: 120,
                    margin: const EdgeInsets.only(left: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Phim ${index + 1}',
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30), // Khoảng cách
            // Tiêu đề cho danh sách cuộn ngang 2
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Gợi Ý Cho Bạn',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),

            // BƯỚC 3: Chèn danh sách cuộn ngang thứ hai
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 8,
                itemBuilder: (context, index) {
                  return Container(
                    width: 150,
                    margin: const EdgeInsets.only(left: 16.0),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Mục ${index + 1}',
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 30),

            // Thêm một số nội dung dọc để đảm bảo màn hình có thể cuộn xuống tận cùng
            ...List.generate(
              5,
              (index) => Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  height: 100,
                  color: Colors.amber,
                  alignment: Alignment.center,
                  child: Text(
                    'Bài viết số ${index + 1}',
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
