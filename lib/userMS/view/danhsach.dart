// lib/view/danhsach.dart
import 'dart:io';
import 'package:flutter/material.dart';
import '../model/user.dart';
import 'package:app_02/userMS/view/trangchu.dart';

class DanhSach extends StatelessWidget {
  final User user;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onTapDetail; // Thêm hàm bắt sự kiện nhấn vào xem chi tiết

  const DanhSach({
    Key? key,
    required this.user,
    required this.onEdit,
    required this.onDelete,
    required this.onTapDetail,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: const Color(0xFFF9F5FF),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      // Sử dụng InkWell để tạo hiệu ứng gợn sóng khi chạm và bắt sự kiện chuyển trang
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTapDetail,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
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
                          fontSize: 18,
                        ),
                      )
                    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user.email,
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: onEdit,
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: onDelete,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
