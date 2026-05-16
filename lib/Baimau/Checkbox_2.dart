import 'package:flutter/material.dart';

class MyCheckboxListTileExample extends StatefulWidget {
  @override
  _MyCheckboxListTileExampleState createState() =>
      _MyCheckboxListTileExampleState();
}

class _MyCheckboxListTileExampleState extends State<MyCheckboxListTileExample> {
  // Biến lưu trạng thái của Checkbox (Mặc định là false - chưa chọn)
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hướng dẫn CheckboxListTile')),
      // Dùng Padding để nội dung không bị sát lề màn hình
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Khởi tạo CheckboxListTile
            CheckboxListTile(
              // 1. Tiêu đề chính của hàng
              title: Text(
                'Đồng ý với các điều khoản sử dụng',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              // 2. Chú thích phụ nhỏ hơn nằm ở dưới (Không bắt buộc phải có)
              subtitle: Text('Nhấn vào bất kỳ đâu trên hàng này để chọn'),

              // 3. Liên kết với biến trạng thái
              value: _isChecked,

              // 4. Đổi màu ô vuông thành xanh lá khi được chọn
              activeColor: Colors.green,

              // 5. Vị trí của ô vuông:
              // - ListTileControlAffinity.leading: Ô vuông nằm bên trái chữ
              // - ListTileControlAffinity.trailing: Ô vuông nằm bên phải chữ (Đây là mặc định)
              controlAffinity: ListTileControlAffinity.leading,

              // 6. Hàm xử lý khi người dùng chạm vào hàng
              onChanged: (bool? newValue) {
                setState(() {
                  _isChecked = newValue ?? false;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
