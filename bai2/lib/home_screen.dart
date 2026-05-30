import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  final int userID;

  HomeScreen({required this.userID});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<dynamic> _results = [];

  bool _isLoading = true;

  String _errorMessage = '';

  @override
  void initState() {
    super.initState();

    _loadResults();
  }

  Future<void> _loadResults() async {
    try {
      final response = await http.get(
        Uri.parse('http://10.0.2.2:5079/api/results/${widget.userID}'),
      );

      if (response.statusCode == 200) {
        setState(() {
          _results = jsonDecode(response.body);

          _isLoading = false;
        });
      } else {
        setState(() {
          _errorMessage = "Không thể tải dữ liệu";

          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();

        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,

        title: Text("KẾT QUẢ HỌC TẬP", style: TextStyle(color: Colors.white)),
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  Image.asset(
                    'assets/images/logo.png',
                    height: 100,
                    width: 100,
                  ),

                  SizedBox(height: 5),

                  Text(
                    "Menu",
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ],
              ),
            ),

            ListTile(leading: Icon(Icons.home), title: Text("Trang chủ")),

            ListTile(leading: Icon(Icons.settings), title: Text("Cài đặt")),

            ListTile(
              leading: Icon(Icons.logout),
              title: Text("Đăng xuất"),

              onTap: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
          ],
        ),
      ),

      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
          ? Center(child: Text(_errorMessage))
          : _results.isEmpty
          ? Center(child: Text("Không có dữ liệu"))
          : _buildResults(),
    );
  }

  Widget _buildResults() {
    Map<String, List<dynamic>> grouped = {};

    for (var item in _results) {
      String key = "${item['academicYear']} - ${item['semester']}";

      if (!grouped.containsKey(key)) {
        grouped[key] = [];
      }

      grouped[key]!.add(item);
    }

    return ListView(
      padding: EdgeInsets.all(16),

      children: grouped.entries.map((entry) {
        return Card(
          elevation: 5,

          margin: EdgeInsets.only(bottom: 20),

          child: Padding(
            padding: EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  entry.key,

                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),

                SizedBox(height: 15),

                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,

                  child: DataTable(
                    columns: [
                      DataColumn(label: Text("Mã MH")),

                      DataColumn(label: Text("Tên môn")),

                      DataColumn(label: Text("QT")),

                      DataColumn(label: Text("Thi")),

                      DataColumn(label: Text("Xếp loại")),
                    ],

                    rows: entry.value.map<DataRow>((item) {
                      return DataRow(
                        cells: [
                          DataCell(Text(item['subjectCode'])),

                          DataCell(Text(item['subjectName'])),

                          DataCell(Text(item['processScore'].toString())),

                          DataCell(Text(item['examScore'].toString())),

                          DataCell(
                            Text(
                              item['finalGrade'],

                              style: TextStyle(
                                color: _getGradeColor(item['finalGrade']),

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Color _getGradeColor(String grade) {
    switch (grade) {
      case 'A':
        return Colors.green;

      case 'B':
        return Colors.blue;

      case 'C':
        return Colors.orange;

      case 'D':
        return Colors.deepOrange;

      case 'F':
        return Colors.red;

      default:
        return Colors.black;
    }
  }
}
