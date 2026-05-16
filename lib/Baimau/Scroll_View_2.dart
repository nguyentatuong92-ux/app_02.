// Bài mẫu thanh cuộn dọc
import 'package:flutter/material.dart';

void main() => runApp(const MyListApp());

class MyListApp extends StatelessWidget {
  const MyListApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Tạo một danh sách dữ liệu giả lập gồm 100 phần tử
    final List<String> items = List<String>.generate(
      100,
      (i) => "Sản phẩm số ${i + 1}",
    );

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Ví dụ ListView.builder')),
        // Khai báo ListView.builder
        body: ListView.builder(
          // itemCount: báo cho Flutter biết có tổng cộng bao nhiêu mục
          itemCount: items.length,
          // itemBuilder: hàm này sẽ xây dựng giao diện cho từng phần tử
          itemBuilder: (BuildContext context, int index) {
            return Card(
              margin: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8.0,
              ),
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.shopping_cart)),
                title: Text(items[index]),
                subtitle: const Text('Nhấn để xem chi tiết...'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            );
          },
        ),
      ),
    );
  }
}
