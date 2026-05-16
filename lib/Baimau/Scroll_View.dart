// Bài mẫu thanh cuộn ngang
import 'package:flutter/material.dart';

// Bước 1: Đổi StatelessWidget thành StatefulWidget
class Scroll_View extends StatefulWidget {
  const Scroll_View({super.key});

  @override
  State<Scroll_View> createState() => _MyCheckboxExampleState();
}

class _MyCheckboxExampleState extends State<Scroll_View> {
  @override
  Widget build(BuildContext context) {
    // Bước 2: Chỉ trả về Scaffold, bỏ MaterialApp vì main.dart đã có rồi
    return Scaffold(
      appBar: AppBar(title: const Text('Ví dụ SingleChildScrollView')),
      // Khai báo SingleChildScrollView ở thẻ body
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        // Chỉ định hướng cuộn (Axis.vertical là cuộn dọc)
        scrollDirection: Axis.vertical,
        // Đặt nội dung dài của bạn vào thuộc tính child
        child: Column(
          children: [
            Container(
              height: 200,
              color: Colors.red,
              margin: const EdgeInsets.only(bottom: 20),
            ),
            Container(
              height: 200,
              color: Colors.green,
              margin: const EdgeInsets.only(bottom: 20),
            ),
            Container(
              height: 200,
              color: Colors.blue,
              margin: const EdgeInsets.only(bottom: 20),
            ),
            Container(
              height: 200,
              color: Colors.orange,
              margin: const EdgeInsets.only(bottom: 20),
            ),
            const Text(
              'Bạn đã cuộn đến cuối trang!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
