import 'package:flutter/material.dart';

void main() {
  // Điểm bắt đầu của ứng dụng
  runApp(const UngDungCuaToi());
}

class UngDungCuaToi extends StatelessWidget {
  const UngDungCuaToi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hướng dẫn Chuyển Trang',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Đặt TrangChu làm màn hình đầu tiên xuất hiện
      home: const TrangChu(),
    );
  }
}

// ==========================================
// 1. TRANG HIỆN TẠI (Trang Chủ)
// ==========================================
class TrangChu extends StatelessWidget {
  const TrangChu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trang Chủ')),
      body: Center(
        // Đây là đối tượng mà bạn sẽ nhấn vào
        child: ElevatedButton(
          onPressed: () {
            // HÀNH ĐỘNG CHUYỂN TRANG BẮT ĐẦU Ở ĐÂY
            // Dùng Navigator.push để đẩy TrangChiTiet lên trên cùng của 스택 (chồng thẻ)
            Navigator.push(
              context,
              MaterialPageRoute(
                // builder là nơi bạn khai báo trang tiếp theo muốn mở ra
                builder: (context) => const TrangChiTiet(),
              ),
            );
          },
          child: const Text('Nhấn để sang Trang Chi Tiết'),
        ),
      ),
    );
  }
}

// ==========================================
// 2. TRANG MỚI (Trang Chi Tiết)
// ==========================================
class TrangChiTiet extends StatelessWidget {
  const TrangChiTiet({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trang Chi Tiết')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // HÀNH ĐỘNG QUAY LẠI
            // Dùng Navigator.pop để gỡ bỏ TrangChiTiet, tự động quay về Trang Chủ
            Navigator.pop(context);
          },
          child: const Text('Quay lại Trang Chủ'),
        ),
      ),
    );
  }
}
