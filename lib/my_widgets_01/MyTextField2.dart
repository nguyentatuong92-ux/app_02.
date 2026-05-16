import "package:flutter/material.dart";

class MyTextField2 extends StatelessWidget {
  const MyTextField2({super.key});

  @override
  Widget build(BuildContext context) {
    // Trả về Scaffold - widget cung cấp bố cục Material Design cơ bản
    return Scaffold(
      // Tiêu đề của ứng dụng
      appBar: AppBar(
        title: const Text(
          "ABBank",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white70,
        elevation: 4,
        actions: [
          IconButton(
            onPressed: () {
              print("b1");
            },
            icon: const Icon(Icons.add_alert_sharp, color: Colors.yellowAccent),
          ),
          IconButton(
            onPressed: () {
              print("b3");
            },
            icon: const Icon(Icons.more_vert, color: Colors.tealAccent),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 50),

              TextField(
                onSubmitted: (value) {
                  print('Nhập Tài khoản $value xong chuyển đến nhập mật khẩu');
                },
                decoration: InputDecoration(
                  labelText: "Tài khoản đăng nhập",
                  labelStyle: TextStyle(
                    color: Colors.teal,
                    fontSize: 25,
                    fontWeight: FontWeight.w500,
                  ),
                  hintText: "Nhập vào số tài khoản của bạn",
                  hintStyle: TextStyle(
                    fontWeight: FontWeight.w900,
                    color: Colors.teal,
                    fontSize: 19,
                  ),
                  prefixIcon: Icon(Icons.account_box_sharp),
                  prefixIconColor: Colors.teal,
                  suffix: Icon(Icons.clear),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 50),

              TextField(
                obscureText: true, // Ẩn nội dung đã nhập
                obscuringCharacter: '*',
                decoration: InputDecoration(
                  labelText: "Mật khẩu",
                  labelStyle: TextStyle(
                    fontSize: 25,
                    color: Colors.teal,
                    fontWeight: FontWeight.bold,
                  ),
                  hintText: "Nhập vào mật khẩu của bạn",
                  hintStyle: TextStyle(fontSize: 19, color: Colors.teal),
                  prefixIcon: Icon(Icons.arrow_right_outlined),
                  prefixIconColor: Colors.teal,
                  suffix: Icon(Icons.close),
                  filled: true,
                  fillColor: Colors.white38,

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              const Text(
                'Quên mật khẩu',
                textAlign: TextAlign.left,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                  color: Colors.brown,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: () {
                  print('Xác Nhận Đăng Nhập');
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

      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Trang chủ"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Tìm kiếm"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Cá nhân"),
        ],
      ),
    );
  } // Đóng hàm build
} // ĐÃ SỬA: Thêm dấu ngoặc nhọn để đóng class
