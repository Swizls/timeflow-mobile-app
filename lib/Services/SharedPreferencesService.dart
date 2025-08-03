import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesService{
  const SharedPreferencesService(this.prefs);

  final SharedPreferences prefs;

  T getValueByKey<T>(String key){
    return prefs.get(key) as T;
  }

  void setValueByKey<T>(String key, T value) async{
    if(value is String)
      await prefs.setString(key, value);
    else if(value is int)
      await prefs.setInt(key, value);
  }

  bool isKeyExists(String key){
    return prefs.containsKey(key);
  }
}