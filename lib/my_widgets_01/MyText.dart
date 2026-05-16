import "package:flutter/material.dart";

class MyText extends StatelessWidget {
  const MyText({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // thanh tieu de
      appBar: AppBar(title: Text(' ung dung 02')),
      // nội dung tiêu đề
      backgroundColor: Colors.lightBlueAccent,

      // màu nền của trang
      body: Center(
        child: Column(
          children: [
            const SizedBox(
              height: 30,
            ), // khoảng cách các dòng (từ trên xuống dưới)
            const Text(
              ' Danh sach Lua chon',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 38, color: Colors.pink),
            ),
            const SizedBox(height: 30),
            const Text(
              ' Xin chao cac ban dang hoc lap trinh flutter',
              textAlign: TextAlign.center, // Căn lề chữ ( căn giữa)
              style: TextStyle(
                fontSize: 28, // cỡ chữ
                fontWeight: FontWeight.bold, // Kiểu Chữ
                color: Colors.lightGreenAccent, // Màu Chữ
                letterSpacing: 1.5, // Tạo khoảng cách các từ
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              ' Gia đình luôn là nguồn cảm hứng bất tận trong thi ca,'
              ' nơi chứa đựng tình yêu thương, sự gắn kết và những kỷ niệm đẹp đẽ',
              textAlign: TextAlign.start, // Căn lề chữ ( căn giữa)
              style: TextStyle(
                fontSize: 25, // cỡ chữ
                fontWeight: FontWeight.w900, // Kiểu Chữ
                color: Colors.yellowAccent, // Màu Chữ
                letterSpacing: 1, // Tạo khoảng cách các từ
              ),
            ),
          ],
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
