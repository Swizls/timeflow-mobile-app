import 'package:fabro_timer/Services/FileServices/IFileService.dart';
import 'package:flutter/cupertino.dart';

import 'ServiceLocator.dart';

class SalaryService implements IService{
  SalaryService(this._fileService);

  static const String SALARY_KEY = 'salary_rate';

  final IFileService _fileService;

  ValueNotifier<double> salaryNotifier = ValueNotifier<double>(0);

  Future<void> init() async => salaryNotifier.value = await _fileService.read<double>(key: SALARY_KEY) ?? 0;

  Future<bool> change(double value) async {
    salaryNotifier.value = value;
    return await _fileService.write<double>(value, filename: 'settings.json', key: SALARY_KEY);
  }

  double calculateSalary(double hours) => salaryNotifier.value * hours;
}