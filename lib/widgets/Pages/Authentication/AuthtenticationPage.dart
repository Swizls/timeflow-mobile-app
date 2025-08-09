import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:flutter/material.dart';

import '../../../Services/AuthenticationService.dart';

class AuthenticationPage extends StatefulWidget {
  AuthenticationPage({super.key});

  @override
  State<AuthenticationPage> createState() => _AuthenticationPageState();
}

class _AuthenticationPageState extends State<AuthenticationPage> {
  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final TextStyle _textStyle = TextStyle(fontSize: 40);
  final TextStyle _buttonTextStyle = TextStyle(fontSize: 20);

  late AuthenticationService _authService;

  bool _isLoading = false;

  String? _loginErrorText;
  String? _passwordErrorText;

  @override
  void initState() {
    super.initState();
    _authService = ServiceLocator.get<AuthenticationService>();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: !_isLoading ? _buildAuthForm() : _buildLoadingScreen(),
    );
  }

  void _login(String login, String password) async{
    setState(() {
      _isLoading = true;
    });

    final login = _loginController.text;
    final password = _passwordController.text;

    bool result = await _authService.login(login, password);

    if(result) {
      Navigator.pushNamed(context, "/home");
    }
    else{
      setState(() {
        _isLoading = false;
        _loginErrorText = 'Incorrect login or password';
        _passwordErrorText = '';
      });
    }
  }

  //WIDGETS

  Widget _buildAuthForm( ) {
    return SafeArea(
      child: Container(
        height: double.infinity,
        padding: EdgeInsets.all(50),
        child: Form(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Authorization", style: _textStyle),
              SizedBox(height: 100),
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Login",
                  suffixIcon: Icon(Icons.login),
                  errorBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.red
                      )
                  ),
                  errorText: _loginErrorText,
                ),
                controller: _loginController,
              ),
              SizedBox(height: 20),
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Password",
                  suffixIcon: Icon(Icons.password),
                  errorText: _passwordErrorText,
                  errorBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.red
                      )
                  ),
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
    );
  }

  Widget _buildLoadingScreen(){
    return Center(
        child: SizedBox(
          width: 100,
          height: 100,
          child: CircularProgressIndicator()
      )
    );
  }
}
