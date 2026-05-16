import 'package:flutter/material.dart';

class FormBasicDemo extends StatefulWidget {
  const FormBasicDemo({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _FormBasicDemoSate();
}

class _FormBasicDemoSate extends State<FormBasicDemo> {
  // Sử dụng Global key để truy cập form
  final _formKey = GlobalKey<FormState>();

  String? _selectedCity;
  bool _isAgreed = false;

  final List<String> _cities = [
    'Hà Nội',
    'TP.HCM',
    'Đà Nẵng',
    'Cần Thơ',
    'Hải Phòng',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Form cơ bản")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 24),

              // --- 3. CÁC NÚT BẤM ---
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        print("Form hợp lệ! Thành phố: $_selectedCity");
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Gửi dữ liệu thành công!'),
                          ),
                        );
                      }
                    },
                    child: const Text("Submit"),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    onPressed: () {
                      _formKey.currentState!.reset();
                      setState(() {
                        _selectedCity = null;
                        _isAgreed = false;
                      });
                    },
                    child: const Text("Reset"),
                  ),
                ],
              ),
            ], // Kết thúc children của Column
          ), // Kết thúc Column
        ), // Kết thúc Form
      ), // Kết thúc Padding của Scaffold
    ); // Kết thúc Scaffold
  } // Kết thúc hàm build
} // Kết thúc Class
