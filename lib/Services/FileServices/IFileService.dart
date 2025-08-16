import 'package:fabro_timer/Services/ServiceLocator.dart';

abstract class IFileService extends IService{
  Future<T> read<T>(String path);
  Future<bool> write<T>(String path, T content);
}