import 'package:around/shared/models/basic_event.dart';

sealed class SavedScreenState {}

class SavedScreenNotAuthenticated extends SavedScreenState {}

class SavedScreenSuccess extends SavedScreenState {
  final List<BasicEvent> events;
  SavedScreenSuccess(this.events);
}
