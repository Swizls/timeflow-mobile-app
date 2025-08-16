import 'package:fabro_timer/Services/SynchronizationService.dart';

class MockSynchronizationService extends SynchronizationService {
  MockSynchronizationService(super.taskModel, super.sharedPreferencesService);

  @override
  Future<bool> sync({bool forceSync = false}) async => true;
}