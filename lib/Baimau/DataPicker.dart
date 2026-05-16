// Bài mẫu chọn ngày tháng năm
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Datapicker extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _FormBasicDemoSate();
}

class _FormBasicDemoSate extends State<Datapicker> {
  // Sử dụng Global key để truy cập form
  final _formKey = GlobalKey<FormState>();
  final _dataOfBrithController = TextEditingController();

  // khai báo biến ngày sinh
  DateTime? _dateOfBrith;
  String? _name;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form co ban')),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Họ và tên',
                  hintText: 'Nhập họ và tên của bạn',
                  border: OutlineInputBorder(),
                ),
                onSaved: (value) {
                  _name = value;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'vui lòng nhập họ tên';
                  }
                },
              ),
              TextFormField(
                controller: _dataOfBrithController,
                decoration: InputDecoration(
                  labelText: 'Ngày sinh',
                  hintText: 'Chọn ngày sinh',
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                readOnly: true,
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    firstDate: DateTime(1990),
                    lastDate: DateTime(2030),
                  );
                  if (pickedDate != null) {
                    // định dạng ngày theo kiểu Việt Nam
                    String fomattedDate = DateFormat(
                      'dd/MM/yyyy',
                    ).format(pickedDate);
                    setState(() {
                      _dataOfBrithController.text = fomattedDate;
                      _dateOfBrith = pickedDate;
                    });
                  }
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return ' Vui lòng chọn ngày sinh';
                  }
                },
              ),

              SizedBox(height: 30),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        _formKey.currentState!.save();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Xin chào $_name ! đã cập nhập dữ iệu thành công',
                            ),
                          ),
                        );
                      }
                    },
                    child: Text('submit'),
                  ),
                  SizedBox(width: 30),
                  ElevatedButton(
                    onPressed: () {
                      _formKey.currentState!.reset();
                      setState(() {
                        _name = null;
                        _dataOfBrithController.text = '';
                      });
                    },
                    child: Text('Reset'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
