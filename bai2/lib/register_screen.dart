import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _fullNameController = TextEditingController();

  final TextEditingController _usernameController = TextEditingController();

  final TextEditingController _passwordController = TextEditingController();

  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final TextEditingController _phoneController = TextEditingController();

  final TextEditingController _addressController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _dobController = TextEditingController();

  bool _isLoading = false;

  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Lỗi"),
          content: Text("Mật khẩu nhập lại không khớp"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("OK"),
            ),
          ],
        ),
      );

      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.post(
        Uri.parse('http://10.0.2.2:5079/api/register'),

        headers: {'Content-Type': 'application/json'},

        body: jsonEncode({
          "fullName": _fullNameController.text.trim(),

          "username": _usernameController.text.trim(),

          "password": _passwordController.text.trim(),

          "phoneNumber": _phoneController.text.trim(),

          "address": _addressController.text.trim(),

          "email": _emailController.text.trim(),

          "dateOfBirth": _dobController.text.trim(),
        }),
      );

      if (response.statusCode == 200) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text("Thành công"),
            content: Text("Đăng ký thành công"),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                child: Text("OK"),
              ),
            ],
          ),
        );
      } else {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: Text("Lỗi"),
            content: Text(response.body),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("OK"),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: Text("Lỗi"),
          content: Text(e.toString()),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("OK"),
            ),
          ],
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade800, Colors.blue.shade300],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),

            child: Card(
              elevation: 10,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Padding(
                padding: EdgeInsets.all(24),

                child: Form(
                  key: _formKey,

                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/logo.png',
                        height: 150,
                        width: 200,
                      ),

                      SizedBox(height: 5),

                      Text(
                        "Đăng ký",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade800,
                        ),
                      ),

                      SizedBox(height: 25),

                      _buildTextField(
                        controller: _fullNameController,
                        label: "Họ và tên",
                        icon: Icons.person,
                      ),

                      SizedBox(height: 15),

                      _buildTextField(
                        controller: _usernameController,
                        label: "Tên đăng nhập",
                        icon: Icons.account_circle,
                      ),

                      SizedBox(height: 15),

                      _buildTextField(
                        controller: _passwordController,
                        label: "Mật khẩu",
                        icon: Icons.lock,
                        obscureText: true,
                      ),

                      SizedBox(height: 15),

                      _buildTextField(
                        controller: _confirmPasswordController,
                        label: "Nhập lại mật khẩu",
                        icon: Icons.lock_outline,
                        obscureText: true,
                      ),

                      SizedBox(height: 15),

                      _buildTextField(
                        controller: _phoneController,
                        label: "Số điện thoại",
                        icon: Icons.phone,
                      ),

                      SizedBox(height: 15),

                      _buildTextField(
                        controller: _addressController,
                        label: "Địa chỉ",
                        icon: Icons.home,
                      ),

                      SizedBox(height: 15),

                      _buildTextField(
                        controller: _emailController,
                        label: "Email",
                        icon: Icons.email,
                      ),

                      SizedBox(height: 15),

                      _buildTextField(
                        controller: _dobController,
                        label: "Ngày sinh (yyyy-MM-dd)",
                        icon: Icons.calendar_today,
                      ),

                      SizedBox(height: 30),

                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _register,

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue.shade800,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          child: _isLoading
                              ? CircularProgressIndicator(color: Colors.white)
                              : Text(
                                  "Đăng ký",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),

                      SizedBox(height: 15),

                      SizedBox(
                        width: double.infinity,
                        height: 55,

                        child: ElevatedButton(
                          onPressed: () {
                            _formKey.currentState!.reset();

                            _fullNameController.clear();
                            _usernameController.clear();
                            _passwordController.clear();
                            _confirmPasswordController.clear();
                            _phoneController.clear();
                            _addressController.clear();
                            _emailController.clear();
                            _dobController.clear();
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.grey,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),

                          child: Text(
                            "Reset",
                            style: TextStyle(fontSize: 18, color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,

    required String label,

    required IconData icon,

    bool obscureText = false,
  }) {
    return TextFormField(
      controller: controller,

      obscureText: obscureText,

      decoration: InputDecoration(
        labelText: label,

        prefixIcon: Icon(icon),

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),

      validator: (value) {
        if (value == null || value.isEmpty) {
          return "Không được để trống";
        }

        if (label == "Email") {
          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
            return "Email không hợp lệ";
          }
        }

        if (label == "Số điện thoại") {
          if (!RegExp(r'^[0-9]{10}$').hasMatch(value)) {
            return "Số điện thoại không hợp lệ";
          }
        }

        return null;
      },
    );
  }
}
