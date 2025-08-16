import 'package:fabro_timer/Services/FileServices/IFileService.dart';

class MockFileService extends IFileService{
  @override
  Future<T?> read<T>({String? filename, String? key}) {
    return Future.value(null);
  }

  @override
  Future<bool> write<T>(T data, {String? filename, String? key}) {
    return Future.value(true);
  }

}