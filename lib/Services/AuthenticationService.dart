import 'dart:convert';
import 'package:fabro_timer/Globals.dart';
import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:fabro_timer/Services/SharedPreferencesService.dart';
import 'package:http/http.dart' as http;

class AuthenticationService implements IService{
  AuthenticationService(this.prefsService){
    _isAuthenticated = prefsService.isKeyExists(EMPLOYEE_ID_KEY);
  }

  static const String EMPLOYEE_ID_KEY = "employeeID";

  final SharedPreferencesService prefsService;

  bool _isAuthenticated = false;

  bool get isAuthenticated => _isAuthenticated;

  Future<bool> login(String login, String password) async{
    String query = "login=$login&password=$password";

    var response;

    try{
      response = await http.get(Uri.parse("${Globals.ApiUrl}/auth?$query"));
    }
    catch(e){
      throw Exception(e);
    }

    if(response.statusCode == 200){
      _isAuthenticated = true;
      String employeeID = jsonDecode(response.body)['id'];
      prefsService.setValueByKey<String>(EMPLOYEE_ID_KEY, employeeID);
    }

    return isAuthenticated;
  }

  void logout(){
    prefsService.removeKey(EMPLOYEE_ID_KEY);
  }
}