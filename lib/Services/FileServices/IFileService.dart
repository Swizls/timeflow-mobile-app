import 'package:fabro_timer/Services/ServiceLocator.dart';

abstract class IFileService extends IService{
  Future<T?> read<T>({String? filename, String? key});
  Future<bool> write<T>(T data, {String? filename, String? key});
}