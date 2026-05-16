import "package:flutter/material.dart";
import 'package:app_02/BaiTap/TrangDanhSach/Danhsach_1.dart';

// BƯỚC 1: CHUYỂN ĐỔI THÀNH StatefulWidget
class DangNhap extends StatefulWidget {
  const DangNhap({super.key});

  @override
  State<DangNhap> createState() => _DangNhapState();
}

class _DangNhapState extends State<DangNhap> {
  // BƯỚC 2: KHAI BÁO CÁC BIẾN CẦN THIẾT
  final TextEditingController taiKhoanController = TextEditingController();
  final TextEditingController matKhauController = TextEditingController();

  // Biến trạng thái để kiểm soát việc ẩn/hiện mật khẩu
  bool _obscurePassword = true;

  // Tạo một "chìa khóa" để quản lý việc kiểm tra lỗi của Form
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ABBank"),
        backgroundColor: Colors.teal,
        elevation: 4,
        actions: [
          IconButton(
            onPressed: () => print("b1"),
            icon: const Icon(Icons.add_alert_sharp, color: Colors.yellowAccent),
          ),
          IconButton(
            onPressed: () => print("b3"),
            icon: const Icon(Icons.more_vert, color: Colors.tealAccent),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Center(
          // BƯỚC 3: BỌC COLUMN BẰNG FORM VÀ GẮN KEY
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 50),

                // BƯỚC 4: DÙNG TextFormField ĐỂ HỖ TRỢ VALIDATOR
                TextFormField(
                  controller: taiKhoanController,
                  decoration: InputDecoration(
                    labelText: "Tài khoản đăng nhập",
                    hintText: "Nhập vào tài khoản của bạn",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  // Bắt lỗi cho ô Tài Khoản
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Vui lòng nhập tài khoản';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 30),

                TextFormField(
                  controller: matKhauController,
                  obscureText: _obscurePassword, // Sử dụng biến trạng thái
                  decoration: InputDecoration(
                    labelText: "Mật khẩu",
                    hintText: "Nhập mật khẩu",
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () {
                        // VÌ ĐÃ LÀ StatefulWidget, NÊN setState KHÔNG CÒN BỊ LỖI
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  // Bắt lỗi nâng cao cho ô Mật Khẩu (như hình bạn chụp)
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Vui lòng nhập mật khẩu';
                    }
                    if (value.length < 8) {
                      return 'Mật khẩu phải có ít nhất 8 ký tự'; // Tôi sửa lại số 8 cho khớp với điều kiện
                    }
                    if (!value.contains(RegExp(r'[A-Z]'))) {
                      return 'Mật khẩu phải có ít nhất 1 chữ in hoa';
                    }
                    if (!value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
                      return 'Mật khẩu phải có ít nhất 1 ký tự đặc biệt';
                    }
                    return null; // Trả về null nghĩa là không có lỗi gì cả
                  },
                ),

                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: () {
                    // BƯỚC 5: KIỂM TRA ĐIỀU KIỆN TRƯỚC KHI CHUYỂN TRANG
                    if (_formKey.currentState!.validate()) {
                      // Nếu tất cả các validator đều trả về null (không có lỗi)
                      String taiKhoan = taiKhoanController.text.trim();

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyText(tenTaiKhoan: taiKhoan),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                      side: const BorderSide(color: Colors.teal, width: 2),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 15,
                    ),
                    elevation: 10,
                    shadowColor: Colors.teal,
                  ),
                  child: const Text(
                    'Xác Nhận Đăng Nhập',
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Trang chủ"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Tìm kiếm"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Cá nhân"),
        ],
      ),
    );
  }
}
