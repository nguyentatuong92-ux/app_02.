import 'package:flutter/material.dart';

class MyText extends StatelessWidget {
  // Khai báo biến để nhận dữ liệu từ trang Đăng Nhập
  final String tenTaiKhoan;

  // Yêu cầu phải truyền 'tenTaiKhoan' vào khi gọi trang này
  const MyText({super.key, required this.tenTaiKhoan});

  @override
  Widget build(BuildContext context) {
    // MỞ SCAFFOLD
    return Scaffold(
      appBar: AppBar(
        title: const Text('ung dung 02'),
        backgroundColor: Colors.lightBlueAccent,
      ),

      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Text(
              'Danh sach Lua chon',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 30, color: Colors.pink),
            ),
            const SizedBox(height: 30),

            // Hiển thị lời chào với tên tài khoản
            Text(
              'Xin chào $tenTaiKhoan,\nchúc bạn học Flutter vui vẻ!',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.lightGreenAccent,
                letterSpacing: 1.5,
              ),
            ),

            const SizedBox(height: 30),
            const Text(
              'Gia dinh luon la nguon cam hung bat tan trong thi ca,\nnoi chua dung tinh yeu thuong, su gan ket...',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ), // KẾT THÚC BODY (Chỉ dùng dấu phẩy, KHÔNG đóng Scaffold ở đây)
      // ĐƯA NÚT NỔI VÀO BÊN TRONG SCAFFOLD
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Lua Chon');
        },
        child: const Icon(Icons.add_comment),
      ),

      // ĐƯA THANH ĐIỀU HƯỚNG BÊN TRONG SCAFFOLD
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          // Đã thêm chữ 'const' để tối ưu mã
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang Chu'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Tim kiem'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Ca Nhan'),
        ],
      ),
    ); // ĐÓNG SCAFFOLD Ở ĐÂY LÀ CHÍNH XÁC NHẤT
  } // ĐÓNG HÀM BUILD
} // ĐÓNG CLASS MYTEXT
