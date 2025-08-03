import 'package:flutter/material.dart';

import '../../../Services/AuthenticationService.dart';

class AuthenticationPage extends StatelessWidget {
  AuthenticationPage({super.key, required this.authenticationService});

  final AuthenticationService authenticationService;

  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextStyle _textStyle = TextStyle(fontSize: 50);
  final TextStyle _buttonTextStyle = TextStyle(fontSize: 30);

  VoidCallback? onAuthSuccess;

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
                  onPressed: () => _login(_loginController.text, _passwordController.text),
                  child: Text("Login", style: _buttonTextStyle),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _login(String login, String password) async{
    final login = _loginController.text;
    final password = _passwordController.text;

    bool result = await authenticationService.login(login, password);

    print("Auth result: $result");

    if(result)
      onAuthSuccess?.call();
  }
}
