import 'package:flutter/material.dart';

class MyAppBar extends StatelessWidget {
  const MyAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // 1. Nút bên trái (Leading)
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () => print('Nhấn vào Menu'),
        ),

        // 2. Tiêu đề (Title)
        title: const Text(
          'Khám Phá AppBar',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true, // Căn giữa tiêu đề

        // 3. Màu sắc và giao diện
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white, // Màu của chữ và icon
        elevation: 10, // Độ đổ bóng (tạo chiều sâu)
        shadowColor: Colors.deepPurpleAccent,

        // 4. Các nút chức năng bên phải (Actions)
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => print('Tìm kiếm'),
          ),
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () => print('Thông báo'),
          ),
          // Menu thả xuống
          PopupMenuButton<String>(
            onSelected: (value) => print('Chọn: $value'),
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'Cài đặt', child: Text('Cài đặt')),
              const PopupMenuItem(value: 'Đăng xuất', child: Text('Đăng xuất')),
            ],
          ),
        ],
      ),
      body: const Center(
        child: Text('Nội dung ứng dụng nằm ở đây'),
      ),
    );
  }
}