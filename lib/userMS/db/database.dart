// lib/db/database.dart
import '../model/user.dart';
import 'package:path/path.dart';

class Database {
  // Biến static (tĩnh) để lưu danh sách dùng chung toàn ứng dụng
  static final List<User> _users = [
    User(
      name: "Nguyễn Văn An",
      email: "nguyenvanan@gmail.com",
      phone: "0123",
      dob: "01/01/2000",
    ),
    User(
      name: "Trần Thị Bình",
      email: "tranthibinh@gmail.com",
      phone: "0456",
      dob: "02/02/2001",
    ),
  ];

  // Hàm lấy toàn bộ danh sách
  static List<User> getAllUsers() {
    return _users;
  }

  // Hàm thêm người dùng
  static void addUser(User user) {
    user.avatarLetter = user.name.isNotEmpty ? user.name[0].toUpperCase() : "";
    _users.add(user);
  }

  // Hàm cập nhật người dùng
  static void updateUser(User updatedUser) {
    int index = _users.indexWhere((u) => u.id == updatedUser.id);
    if (index != -1) {
      updatedUser.avatarLetter = updatedUser.name.isNotEmpty
          ? updatedUser.name[0].toUpperCase()
          : "";
      _users[index] = updatedUser;
    }
  }

  // Hàm xóa người dùng
  static void deleteUser(String id) {
    _users.removeWhere((u) => u.id == id);
  }
}
