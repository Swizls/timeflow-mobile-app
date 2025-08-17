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
  Future<T?> read<T>({String? filename, String? key}) async {
    if(key == null)
      return null;

    if(!isKeyExists(key))
      return null;

    return prefs.get(key) as T;
  }

  @override
  Future<bool> write<T>(T value, {String? filename, String? key}) {
    if(key == null)
      return Future.value(false);

    if(value is String)
      return prefs.setString(key, value);
    else if(value is int)
      return prefs.setInt(key, value);

    return Future.value(false);
  }
}