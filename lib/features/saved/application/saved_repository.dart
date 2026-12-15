import 'package:around/features/saved/application/saved_screen_state.dart';

abstract class SavedRepository {
  Future<SavedScreenState> getSaved();

  Future<void> toggleSave(String eventUuid);
}
