import 'package:shared_preferences/shared_preferences.dart';
import 'IFileService.dart';

class SharedPreferencesService implements IFileService{
  SharedPreferencesService(this.prefs);

  final SharedPreferences prefs;

  bool isKeyExists(String key){
    return prefs.containsKey(key);
  }

  void removeKey(String key) async{
    await prefs.remove(key);
  }

  @override
  Future<T> read<T>(String key) async {
    return prefs.get(key) as T;
  }

  @override
  Future<bool> write<T>(String key, T value) {
    if(value is String)
      return prefs.setString(key, value);
    else if(value is int)
      return prefs.setInt(key, value);

    return Future<bool>.value(false);
  }
}