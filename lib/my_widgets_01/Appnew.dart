import 'package:flutter/material.dart';

class Appnew extends StatelessWidget {
  const Appnew({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // 1. Màu nền của thanh AppBar
        backgroundColor: Colors.blueAccent,

        // 2. Độ đổ bóng (tạo cảm giác nổi lên khỏi mặt màn hình)
        elevation: 4.0,

        // 3. Nút bên trái (leading)
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {
            // Viết mã mở menu ở đây
            print("Đã bấm nút Menu");
          },
        ),

        // 4. Tiêu đề (title)
        title: const Text(
          "Trang chủ",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),

        // Đặt tiêu đề ở giữa màn hình (true) hoặc lệch trái (false)
        centerTitle: true,

        // 5. Các nút hành động bên phải (actions)
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              print("Đã bấm nút Tìm kiếm");
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white),
            onPressed: () {
              print("Đã bấm nút Thông báo");
            },
          ),
        ],
      ),

      // KẾT THÚC PHẦN APPBAR
      body: const Center(child: Text('Nội dung chính của ứng dụng nằm ở đây!')),
    );
  }
}
