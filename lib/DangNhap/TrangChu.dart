import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ==========================================
// 1. MÀN HÌNH ĐĂNG NHẬP
// ==========================================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Bộ điều khiển để lấy văn bản từ Ô nhập liệu (TextField)
  final TextEditingController _usernameController = TextEditingController();

  // Hàm xử lý khi người dùng ấn nút "Đăng nhập"
  Future<void> _handleLogin() async {
    String enteredName = _usernameController.text.trim();

    if (enteredName.isEmpty) {
      // Nếu chưa nhập gì thì thông báo nhắc nhở
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập tên đăng nhập!')),
      );
      return;
    }

    // LƯU VÀO SHARED PREFERENCES:
    final prefs = await SharedPreferences.getInstance();
    // Lưu chuỗi text vào bộ nhớ với nhãn khóa là 'saved_username'
    await prefs.setString('saved_username', enteredName);

    // CHUYỂN SANG TRANG MỚI (HomeScreen):
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomeScreen(username: enteredName),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Đăng Nhập')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(
                labelText: 'Tên đăng nhập',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _handleLogin, // Gọi hàm xử lý lưu và chuyển trang
              child: const Text('Đăng nhập và Lưu tên'),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 2. MÀN HÌNH TRANG CHỦ (Hiển thị sau khi đăng nhập)
// ==========================================
class HomeScreen extends StatelessWidget {
  final String username;
  const HomeScreen({super.key, required this.username});

  // Hàm xử lý Đăng xuất (Xóa tên đã lưu trong bộ nhớ)
  Future<void> _handleLogout(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('saved_username'); // Xóa key này khỏi bộ nhớ máy

    // Quay lại màn hình đăng nhập
    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Trang Chủ'),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Chào mừng bạn đã quay trở lại,',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Text(
              username, // Hiển thị cái tên lấy từ bộ nhớ ra
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red[100]),
              onPressed: () => _handleLogout(context),
              child: const Text(
                'Đăng xuất (Xóa bộ nhớ tạm)',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
