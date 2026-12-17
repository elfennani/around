import 'package:around/shared/models/list_mode.dart';

class DiscoverState {
  final ListMode listMode;

  new({required this.listMode});

  DiscoverState copyWith({ListMode? listMode}) {
    return DiscoverState(listMode: listMode ?? this.listMode);
  }
}
