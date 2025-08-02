import 'package:flutter/material.dart';

class AuthenticationPage extends StatelessWidget {
  AuthenticationPage({super.key});

  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextStyle _textStyle = TextStyle(fontSize: 50);
  final TextStyle _buttonTextStyle = TextStyle(fontSize: 30);

  @override
  Widget build(BuildContext context) {
    return Material(
      child: SafeArea(
        child: Container(
          height: double.infinity,
          padding: EdgeInsets.all(50),
          child: Form(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Authorization", style: _textStyle),
                SizedBox(height: 100),
                TextField(
                  decoration: InputDecoration(
                      labelText: "Login",
                      suffixIcon: Icon(Icons.login),
                  ),
                  controller: _loginController),
                SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    labelText: "Passwrod",
                    suffixIcon: Icon(Icons.password),
                  ),
                  obscureText: true,
                  controller: _passwordController,
                ),
                SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () {},
                  child: Text("Login", style: _buttonTextStyle),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
