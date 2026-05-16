// lib/view/user_detail.dart
import 'dart:io';
import 'package:flutter/material.dart';
import '../model/user.dart';

class UserDetail extends StatelessWidget {
  final User user;

  const UserDetail({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Chi tiết người dùng"),
        // Nút quay lại (Back) tự động được thêm vào khi dùng Navigator.push
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Hiển thị ảnh đại diện kích thước lớn
            Center(
              child: CircleAvatar(
                radius: 80,
                backgroundColor: const Color(0xFFD0E4FF),
                backgroundImage: user.imagePath.isNotEmpty
                    ? FileImage(File(user.imagePath))
                    : null,
                child: user.imagePath.isEmpty
                    ? Text(
                        user.avatarLetter,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF004493),
                          fontSize: 60,
                        ),
                      )
                    : null,
              ),
            ),
            const SizedBox(height: 24),
            // Hiển thị các thông tin khác
            Text(
              user.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildInfoRow(Icons.email, "Email", user.email),
            _buildInfoRow(Icons.phone, "Số điện thoại", user.phone),
            _buildInfoRow(Icons.cake, "Ngày sinh", user.dob),
          ],
        ),
      ),
    );
  }

  // Hàm hỗ trợ tạo các dòng thông tin cho gọn mã
  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueGrey, size: 28),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              Text(value, style: const TextStyle(fontSize: 18)),
            ],
          ),
        ],
      ),
    );
  }
}
