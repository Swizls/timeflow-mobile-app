import 'package:fabro_timer/Services/SynchronizationService.dart';

class MockSynchronizationService extends SynchronizationService {
  MockSynchronizationService(super.taskModel, super.sharedPreferencesService, super.jsonFileService);

  @override
  Future<bool> sync({bool forceSync = false}) async => true;
}