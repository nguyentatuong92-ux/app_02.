import "package:flutter/material.dart";

class MyScaffold extends StatelessWidget{
  const MyScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // thanh tieu de
        appBar: AppBar(
          title: Text(' ung dung 02'),
        ),
      backgroundColor: Colors.lightBlueAccent,

      body: Center(child: Text('Noi dung chinh'),),

      floatingActionButton: FloatingActionButton(
          onPressed:( ){print('Lua Chon');},
          child: const Icon(Icons.add_comment),
      ),
      bottomNavigationBar: BottomNavigationBar(items: [
        BottomNavigationBarItem(icon: Icon(Icons.home),label:'Trang Chu'),
        BottomNavigationBarItem(icon: Icon(Icons.search),label:'Tim kiem'),
        BottomNavigationBarItem(icon: Icon(Icons.person),label:'Ca Nhan'),
      ]),
    );
  }
}


