import 'package:flutter/material.dart';
import 'package:giris/screens/home_screen.dart';
import 'package:giris/screens/sign_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyForm extends StatefulWidget {
  final String emailName;
  final String passName;
  final TextEditingController emailController;
  final TextEditingController passController;
  MyForm({
    super.key,
    required this.emailName,
    required this.passName,
    required this.emailController,
    required this.passController,
  });

  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final _formKey = GlobalKey<FormState>();
  String savedEmail = "";
  String savedPass = "";

  Future<void> _login(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    savedEmail = prefs.getString('email') ?? "";
    savedPass = prefs.getString('pass') ?? "";

    if (savedEmail.isNotEmpty &&
        savedPass.isNotEmpty &&
        widget.emailController.text == savedEmail &&
        widget.passController.text == savedPass) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: const Text("Başarılı Giriş")));

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );

      await prefs.setBool('isLoggedIn', true);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Başarısız Giriş")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 36),
            child: TextFormField(
              controller: widget.emailController,
              decoration: InputDecoration(
                labelText: widget.emailName,
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Ad Boş Girilemez";
                }
                if (!value.contains("@")) {
                  return "Geçerli bir Eposta giriniz";
                }
                return null;
              },
            ),
          ),

          const SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 36.0),
            child: TextFormField(
              obscureText: true,
              controller: widget.passController,
              decoration: InputDecoration(
                labelText: widget.passName,
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Şifre Boş Girilemez";
                }
                if (value.length < 6) {
                  return "Şifre en az 6 karakterli olmalıdır";
                }
                return null;
              },
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    _login(context);
                  }
                },
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "Giriş Yap",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              GestureDetector(
                onTap: () => Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => SignScreen()),
                ),
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "Kayıt Ol",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
