import 'package:flutter/material.dart';
import 'package:kuis_124230026/screens/homePage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  bool isLoginSuccess = false;

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              children: [
                Text(
                  "Login",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),

                _usernameField(_usernameCtrl),
                SizedBox(height: 15),
                _passwordField(_passwordCtrl),
                SizedBox(height: 15),
                _loginBtn(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _usernameField(TextEditingController ctrl) {
    return TextFormField(
      enabled: true,
      controller: ctrl,
      decoration: InputDecoration(labelText: "Username"),
    );
  }

  Widget _passwordField(TextEditingController ctrl) {
    return TextFormField(
      enabled: true,
      obscureText: true,
      controller: ctrl,
      decoration: InputDecoration(labelText: "Password"),
    );
  }

  Widget _loginBtn() {
    return ElevatedButton(onPressed: _login, child: Text("Login"));
  }

  void _login() {
    if (_usernameCtrl.text == "aurel" && _passwordCtrl.text == "026") {
      setState(() {
        isLoginSuccess = true;
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => HomePage(username: _usernameCtrl.text),
          ),
        );
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.green.shade500,
          content: Center(child: Text("Login Berhasil")),
        ),
      );
    } else {
      setState(() {
        isLoginSuccess = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red.shade500,
          content: Center(child: Text("Login Gagal")),
        ),
      );
    }
  }
}
