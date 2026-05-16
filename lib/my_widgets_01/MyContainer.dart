import "package:flutter/material.dart";

class MyContainer extends StatelessWidget {
  const MyContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // thanh tieu de
      appBar: AppBar(title: Text(' ung dung 02')),
      backgroundColor: Colors.lightBlueAccent,

      body: Center(
        // Tạo khung
        child: Container(
          width: 280,
          // chiều rộng của khung
          height: 120,
          // chiều cao của khung
          padding: const EdgeInsets.all(20),
          //Khoảng cách từ viền hộp vào nội dung bên trong (20 đơn vị).
          decoration: BoxDecoration(
            color: Colors.yellowAccent, // màu nền khung
            borderRadius: BorderRadius.circular(20), // tạo độ bo góc khung
            boxShadow: [
              BoxShadow(
                color: Colors.pink.withOpacity(1), // tạo màu bao quanh khung
                spreadRadius: 5, // tạo độ bóng xung quanh khung
                blurRadius: 7,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Align(
            alignment: Alignment.center, // căn chỉnh chữ vào giữa
            child: const Text(
              'Nguyễn Tá Tưởng !', // tạo chữ trong khung
              style: TextStyle(
                // tạo màu, cỡ chữ trong khung
                color: Colors.lightBlue,
                fontSize: 25,
              ),
            ),
          ),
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
