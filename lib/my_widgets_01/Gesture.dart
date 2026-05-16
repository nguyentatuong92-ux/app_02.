import "package:flutter/material.dart";

class Gesture extends StatelessWidget {
  const Gesture({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // thanh tieu de
      appBar: AppBar(title: Text(' ung dung 02')),
      backgroundColor: Colors.lightBlueAccent,

      body: Center(
        child: Column(
          children: [
            SizedBox(height: 50),

            GestureDetector(
              onTap: () {
                print('cham 1 lan');
              },
              onDoubleTap: () {
                print('cham 2 lan');
              },
              onPanUpdate: (details) {
                print('keo--di chuyen-- ${details.delta}');
              },
              child: Container(
                width: 200,
                height: 100,
                color: Colors.lightGreenAccent,
                child: Center(child: Text('cham vao toi ..')),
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
