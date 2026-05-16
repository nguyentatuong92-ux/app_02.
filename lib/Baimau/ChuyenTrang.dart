import 'package:flutter/material.dart';

void main() {
  runApp(const UngDungTruyenDuLieu());
}

class UngDungTruyenDuLieu extends StatelessWidget {
  const UngDungTruyenDuLieu({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Truyền Dữ Liệu Flutter',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const TrangDanhSach(), // Bắt đầu ở trang danh sách
    );
  }
}

// ==========================================
// 1. TRANG HIỆN TẠI (Trang gửi dữ liệu đi)
// ==========================================
class TrangDanhSach extends StatelessWidget {
  const TrangDanhSach({super.key});

  @override
  Widget build(BuildContext context) {
    // Dữ liệu mẫu mà chúng ta muốn truyền đi
    String duLieuCanTruyen = 'Mạch ESP32';

    return Scaffold(
      appBar: AppBar(title: const Text('Trang Danh Sách')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // SỬ DỤNG NAVIGATOR ĐỂ CHUYỂN TRANG VÀ GỬI DỮ LIỆU
            Navigator.push(
              context,
              MaterialPageRoute(
                // Khi gọi TrangChiTietSanPham, ta bắt buộc phải truyền giá trị vào biến tenSanPham
                builder: (context) =>
                    TrangChiTietSanPham(tenSanPham: duLieuCanTruyen),
              ),
            );
          },
          // Hiển thị tên dữ liệu trên nút bấm cho rõ ràng
          child: Text('Xem chi tiết: $duLieuCanTruyen'),
        ),
      ),
    );
  }
}

// ==========================================
// 2. TRANG MỚI (Trang nhận dữ liệu)
// ==========================================
class TrangChiTietSanPham extends StatelessWidget {
  // BƯỚC 1: Khai báo một biến để chứa dữ liệu được truyền tới
  // Từ khóa 'final' nghĩa là giá trị này sẽ không thay đổi sau khi được gán
  final String tenSanPham;

  // BƯỚC 2: Yêu cầu dữ liệu này trong Hàm khởi tạo (Constructor)
  // 'required' nghĩa là bắt buộc phải có dữ liệu này thì mới mở được trang
  const TrangChiTietSanPham({super.key, required this.tenSanPham});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // BƯỚC 3: Sử dụng dữ liệu đã nhận được để hiển thị trên tiêu đề
        title: Text(tenSanPham),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Bạn đang xem thông tin của:',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            // Sử dụng dữ liệu một lần nữa ở giữa màn hình
            Text(
              tenSanPham,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                // Nút quay lại trang trước
                Navigator.pop(context);
              },
              child: const Text('Quay lại'),
            ),
          ],
        ),
      ),
    );
  }
}
