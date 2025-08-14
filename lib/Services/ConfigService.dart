import 'dart:convert';
import 'dart:io';
import 'package:fabro_timer/Services/ServiceLocator.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

class ConfigService implements IService{
  static const String configName = "settings.json";

  VoidCallback? onSalaryRateChanged;

  double salaryRate = 0;

  Future<void> init() async => salaryRate = await getSalaryRate();

  static Future<double> getSalaryRate() async{
    final configFile = await _getConfigFile();

    if(!await configFile.exists()){
      final content = await rootBundle.loadString(configName);
      final json = jsonDecode(content);
      return json['salary_rate'];
    }

    final String content = await configFile.readAsString();
    final json = jsonDecode(content);
    return json['salary_rate'];
  }

  Future<void> setSalaryRate(double rate) async{
    if(kIsWeb){
      throw Exception("Writing files on web is not accessible");
    }

    final configFile = await _getConfigFile();

    if (!await configFile.exists()) {
      final defaultContent = await rootBundle.loadString('assets/configs/$configName');
      await configFile.writeAsString(defaultContent);
    }

    final content = await configFile.readAsString();
    final jsonMap = jsonDecode(content);
    jsonMap['salary_rate'] = rate;

    await configFile.writeAsString(jsonEncode(jsonMap));
    onSalaryRateChanged?.call();
  }

  static Future<File> _getConfigFile() async{
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/$configName');
  }
}