import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
// Import file chứa giao diện đăng nhập ở trên vào
import 'package:app_02/DangNhap/TrangChu.dart';

void main() async {
  // Bắt buộc phải có dòng này khi gọi các tính năng bất đồng bộ trước hàm runApp()
  WidgetsFlutterBinding.ensureInitialized();

  // ĐỌC DỮ LIỆU ĐỂ KIỂM TRA TỰ ĐỘNG ĐĂNG NHẬP:
  final prefs = await SharedPreferences.getInstance();
  String? savedName = prefs.getString('saved_username');

  // Khởi chạy ứng dụng và truyền cái tên đã lưu vào (nếu có)
  runApp(MyApp(initialUsername: savedName));
}

class MyApp extends StatelessWidget {
  final String? initialUsername;
  const MyApp({super.key, this.initialUsername});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ví dụ Shared Preferences',
      theme: ThemeData(primarySwatch: Colors.blue),
      // BIỆN PHÁP CHUYỂN TRANG TỰ ĐỘNG:
      // Nếu initialUsername không phải null (đã có tên lưu từ trước) -> Vào thẳng HomeScreen
      // Nếu chưa có dữ liệu (null) -> Bắt buộc vào LoginScreen để đăng nhập
      home: initialUsername != null
          ? HomeScreen(username: initialUsername!)
          : const LoginScreen(),
    );
  }
}
