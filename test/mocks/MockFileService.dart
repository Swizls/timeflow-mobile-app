import 'package:fabro_timer/Services/FileServices/IFileService.dart';

class MockFileService extends IFileService{
  @override
  Future<T> read<T>(String path) {
    return Future<T>.value(null);
  }

  @override
  Future<bool> write<T>(String path, T content) {
    return Future<bool>.value(true);
  }

}