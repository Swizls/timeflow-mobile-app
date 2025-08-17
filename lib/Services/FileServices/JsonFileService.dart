import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

import 'IFileService.dart';

class JsonFileService implements IFileService{
  @override
  Future<T?> read<T>({String? filename, String? key}) async{
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/$filename');

    if(!await file.exists())
      return null;

    final String content = await file.readAsString();

    if(content.isEmpty)
      return null;

    final json = jsonDecode(content);
    return json[key] as T;
  }

  @override
  Future<bool> write<T>(T data, {String? filename, String? key}) async{
    if(kIsWeb){
      throw Exception("Writing files on web is not accessible");
    }

    if(filename == null)
      throw Exception("Required parameter for JsonFileService 'filename' is null");

    if(key == null)
      throw Exception("Required parameter for JsonFileService 'key' is null");

    final directory = await getApplicationDocumentsDirectory();
    var file = File('${directory.path}/$filename');

    if (!await file.exists())
      file = await file.create();

    final content = await file.readAsString();

    Map<String, dynamic> jsonMap = {};

    if(content.isNotEmpty){
      jsonMap = jsonDecode(content);
    }

    jsonMap[key] = data;
    await file.writeAsString(jsonEncode(jsonMap));

    return true;
  }
}