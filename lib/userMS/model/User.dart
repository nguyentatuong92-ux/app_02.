// lib/model/user.dart

class User {
  String id;
  String name;
  String email;
  String phone;
  String dob;
  String avatarLetter;
  String imagePath; // Thêm thuộc tính lưu đường dẫn ảnh

  User({
    this.id = '',
    required this.name,
    required this.email,
    required this.phone,
    required this.dob,
    this.avatarLetter = '',
    this.imagePath = '', // Mặc định là rỗng
  }) {
    if (id.isEmpty) {
      id = DateTime.now().millisecondsSinceEpoch.toString();
    }
    if (avatarLetter.isEmpty && name.isNotEmpty) {
      avatarLetter = name[0].toUpperCase();
    }
  }
}
