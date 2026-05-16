import "package:flutter/material.dart";

class Cotvadong extends StatelessWidget {
  const Cotvadong({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // thanh tieu de
      appBar: AppBar(title: Text(' ung dung 02')),
      backgroundColor: Colors.lightBlueAccent,

      // Body của Scaffold chứa nội dung chính
      body: Container(
        color: Colors.grey[200], // Thêm màu nền để dễ nhìn không gian
        width: double.infinity, // Mở rộng chiều rộng tối đa
        height: double.infinity, // Mở rộng chiều cao tối đa
        // --- VÍ DỤ COLUMN ---
        // Column sắp xếp các phần tử từ trên xuống dưới
        child: Column(
          // Căn giữa các phần tử theo chiều dọc (Trục chính của Column)
          mainAxisAlignment: MainAxisAlignment.center,
          // Căn giữa các phần tử theo chiều ngang (Trục chéo của Column)
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Đây là một Column',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20), // Tạo khoảng trống 20 pixel
            // --- VÍ DỤ ROW ---
            // Row sắp xếp các phần tử từ trái sang phải
            // Chúng ta đặt Row này làm một "đứa con" (child) của Column trên
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16.0),
              child: Row(
                // Phân chia đều khoảng trống giữa các phần tử theo chiều ngang
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                // Căn dưới đáy các phần tử theo chiều dọc
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Hộp màu đỏ
                  Container(width: 50, height: 50, color: Colors.red),
                  // Hộp màu xanh lá (cao hơn để thấy rõ crossAxisAlignment)
                  Container(width: 50, height: 80, color: Colors.green),
                  // Hộp màu xanh dương
                  Container(width: 50, height: 50, color: Colors.blue),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
