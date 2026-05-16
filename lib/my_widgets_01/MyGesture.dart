import 'package:flutter/material.dart';

void main() {
  runApp(const MyGesture());
}

class MyGesture extends StatelessWidget {
  const MyGesture({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const GestureDetectorDemo(),
    );
  }
}

// Chúng ta dùng StatefulWidget để có thể cập nhật giao diện khi người dùng thao tác
class GestureDetectorDemo extends StatefulWidget {
  const GestureDetectorDemo({Key? key}) : super(key: key);

  @override
  _GestureDetectorDemoState createState() => _GestureDetectorDemoState();
}

class _GestureDetectorDemoState extends State<GestureDetectorDemo> {
  // Biến lưu trữ thông báo và màu sắc của hộp
  String _message = 'Hãy thử chạm vào hộp bên dưới!';
  Color _boxColor = Colors.blue;

  // Hàm này được gọi để cập nhật màu và chữ trên màn hình
  void _updateState(String newMessage, Color newColor) {
    setState(() {
      _message = newMessage;
      _boxColor = newColor;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tìm hiểu GestureDetector'),
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center, // Căn giữa theo chiều dọc
          children: [
            // Hiển thị thông báo hành động
            Text(
              _message,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30), // Khoảng cách giữa chữ và hộp
            // Bắt đầu sử dụng GestureDetector
            GestureDetector(
              // 1. Chạm một lần
              onTap: () {
                _updateState('Bạn vừa Nhấn (Tap)!', Colors.green);
              },

              // 2. Chạm hai lần liên tiếp thật nhanh
              onDoubleTap: () {
                _updateState('Bạn vừa Nhấn đúp (Double Tap)!', Colors.orange);
              },

              // 3. Chạm và giữ một lúc
              onLongPress: () {
                _updateState('Bạn vừa Nhấn giữ (Long Press)!', Colors.red);
              },

              // 4. Kéo/Vuốt ngón tay trên bề mặt hộp
              onPanUpdate: (details) {
                _updateState('Bạn đang Vuốt (Swipe/Pan)!', Colors.purple);
              },

              // Widget con (child) được bọc bên trong GestureDetector
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: _boxColor, // Màu sắc thay đổi theo biến _boxColor
                  borderRadius: BorderRadius.circular(15), // Bo tròn các góc
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    'Tương tác với tôi',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
