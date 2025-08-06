import 'dart:convert';

import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:fabro_timer/Services/SharedPreferencesService.dart';
import 'package:http/http.dart' as http;

class AuthenticationService extends IService{
  AuthenticationService(this.prefsService);

  static const String API_URL = "http://fabrotimerapi-production.up.railway.app";

  final SharedPreferencesService prefsService;

  bool isAuthenticated = false;

  Future<bool> login(String login, String password) async{
    String query = "login=$login&password=$password";

    var response = await http.get(Uri.parse("$API_URL/auth?$query"));

    isAuthenticated = response.statusCode == 200;

    String employeeID = jsonDecode(response.body)['id'];

    prefsService.setValueByKey<String>("employeeID", employeeID);

    return isAuthenticated;
  }
}