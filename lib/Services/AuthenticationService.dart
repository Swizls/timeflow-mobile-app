import 'package:http/http.dart' as http;

class AuthenticationService{
  static const String API_URL = "http://fabrotimerapi-production.up.railway.app";

  bool isAuthenticated = false;

  Future<bool> login(String login, String password) async{
    String query = "login=$login&password=$password";

    var response = await http.get(Uri.parse("$API_URL/auth?$query"));

    isAuthenticated = response.statusCode == 200;

    return isAuthenticated;
  }
}