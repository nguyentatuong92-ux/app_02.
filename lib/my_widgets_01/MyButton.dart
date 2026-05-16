import "package:flutter/material.dart";

class MyButton extends StatelessWidget {
  const MyButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // thanh tieu de
      appBar: AppBar(title: Text(' ung dung 02')),
      backgroundColor: Colors.lightBlueAccent,

      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50),
            // chiều rộng nút nhấn
            // ElevatedButton là một button nổi với hiệu ứng đổ bóng,
            // thường được sử dụng cho các hành động chính trong ứng dụng.
            ElevatedButton(
              onPressed: () {
                print('ElevatedButton');
              },
              //  tạo nội dung chữ, cỡ chũ
              child: Text('ElevatedButton', style: TextStyle(fontSize: 25)),
            ),
            SizedBox(height: 20),
            // chiều cao nút nhấn
            // TextButton là nút chỉ có chữ, không có viền hay nền,
            // thường dùng cho các hành động phụ (như "Hủy" hoặc "Bỏ qua").
            TextButton(
              onPressed: () {
                print('TextButton');
              }, // tạo nội dung nút nhấn, cỡ chữ
              child: const Text('TextButton', style: TextStyle(fontSize: 25)),
            ),
            const SizedBox(height: 20),
            // tạo khoảng cách giữa các nút nhấn
            // IconButton là button chỉ gồm icon,
            // không có văn bản,
            // thường dùng trong AppBar, ToolBar.
            IconButton(
              onPressed: () {
                print(IconButton);
              }, // tạo icon
              icon: const Icon(Icons.access_alarm),
              iconSize: 60, // kích thước icon
            ),
            const SizedBox(height: 20),

            // FloatingActionButton là button hình tròn,
            // nổi trên giao diện,
            // thường dùng cho hành động chính của màn hình.
            // (Lưu ý: Thường nút này được đặt ở thuộc tính floatingActionButton của Scaffold,
            // nhưng ở đây ta đặt trong Column để minh họa cùng các nút khác).
            FloatingActionButton(
              onPressed: () {
                print('FloatingActionButton');
              },
              child: const Icon(Icons.accessibility_sharp),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print('Lua Chon');
        },
        child: const Icon(Icons.add_comment),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang Chu'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Tim kiem'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Ca Nhan'),
        ],
      ),
    );
  }
}
