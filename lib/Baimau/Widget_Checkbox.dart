import 'package:flutter/material.dart';

// 1. Phải sử dụng StatefulWidget vì giao diện cần thay đổi khi bạn tick vào Checkbox
class MyCheckboxExample extends StatefulWidget {
  @override
  _MyCheckboxExampleState createState() => _MyCheckboxExampleState();
}

class _MyCheckboxExampleState extends State<MyCheckboxExample> {
  // 2. Tạo một biến để lưu trạng thái của Checkbox (Mặc định ban đầu là false - chưa chọn)
  bool _isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Hướng dẫn Checkbox')),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center, // Canh giữa màn hình
          children: [
            // 3. Khởi tạo Widget Checkbox
            Checkbox(
              value: _isChecked, // Gắn giá trị của Checkbox với biến _isChecked
              activeColor: Colors.blue, // Đổi màu nền thành xanh dương khi tick
              // 4. Hàm này chạy khi người dùng chạm vào Checkbox
              onChanged: (bool? newValue) {
                // Sử dụng setState để báo cho Flutter biết cần vẽ lại màn hình
                setState(() {
                  // Cập nhật biến _isChecked bằng giá trị mới
                  // Dấu ?? false nghĩa là nếu newValue bị null, nó sẽ mặc định là false
                  _isChecked = newValue ?? false;
                });
              },
            ),

            // 5. Hiển thị văn bản phản hồi theo trạng thái
            Text(
              _isChecked ? 'Bạn đã chọn tôi!' : 'Hãy chọn tôi đi!',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
