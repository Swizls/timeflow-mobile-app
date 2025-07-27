import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';

class ConfigService{
  static const String configPath = "configs/settings.json";

  static Future<double> getSalaryRate() async{
    if(kIsWeb){
      String content = await rootBundle.loadString(configPath);
      final json = jsonDecode(content);
      return json['salary_rate'];
    }

    final jsonFile = File(configPath);

    try{
      String content = await jsonFile.readAsString();
      var json = jsonDecode(content);
      return json['salary_rate'];
    }
    catch (e){
      throw Exception("Settings file does not exist\n $e");
    }
  }

  static Future<void> setSalaryRate(double rate) async{
    if(kIsWeb){
      throw Exception("Writing files on web is not accessible");
    }

    String content = await rootBundle.loadString(configPath);
    final json = jsonDecode(content);
    json['salary_rate'] = rate;
    await File(configPath).writeAsString(jsonEncode(json));
  }
}