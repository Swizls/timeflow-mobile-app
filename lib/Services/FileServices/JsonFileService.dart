import 'dart:convert';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'IFileService.dart';

class JsonFileService implements IFileService{
  static const String configName = "settings.json";

  VoidCallback? onSalaryRateChanged;

  double salaryRate = 0;

  Future<void> init() async => salaryRate = await read<double>('salary_rate');

  @override
  Future<T> read<T>(String key) async{
    final configFile = await _getConfigFile();

    if(!await configFile.exists()){
      final content = await rootBundle.loadString(configName);
      final json = jsonDecode(content);
      return json[key];
    }

    final String content = await configFile.readAsString();
    final json = jsonDecode(content);
    return json[key];
  }

  @override
  Future<bool> write<T>(String key, T data) async{
    if(kIsWeb){
      throw Exception("Writing files on web is not accessible");
    }

    if(data !is double){
      return false;
    }

    final configFile = await _getConfigFile();

    if (!await configFile.exists()) {
      final defaultContent = await rootBundle.loadString('assets/configs/$configName');
      await configFile.writeAsString(defaultContent);
    }

    final content = await configFile.readAsString();
    final jsonMap = jsonDecode(content);
    jsonMap[key] = content;

    await configFile.writeAsString(jsonEncode(jsonMap));
    onSalaryRateChanged?.call();
    return true;
  }

  static Future<File> _getConfigFile() async{
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/$configName');
  }
}