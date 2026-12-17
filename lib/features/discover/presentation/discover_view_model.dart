import 'package:around/features/discover/presentation/discover_state.dart';
import 'package:around/shared/models/list_mode.dart';
import 'package:around/shared/providers/prefs_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final discoverViewModelProvider =
    NotifierProvider<DiscoverViewModel, DiscoverState>(DiscoverViewModel.new);

class DiscoverViewModel extends Notifier<DiscoverState> {
  late final SharedPreferences prefs;

  @override
  DiscoverState build() {
    prefs = ref.read(prefsProvider);
    return DiscoverState(
      listMode: prefs.getBool('list_mode_card') ?? true ? .card : .list,
    );
  }

  void setListMode(ListMode mode) {
    state = state.copyWith(listMode: mode);
    prefs.setBool("list_mode_card", mode == .card);
  }
}
