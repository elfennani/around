import 'dart:typed_data';

import 'package:around/features/profile/application/proflle_state.dart';

abstract class ProfileRepository {
  Future<ProfileState> getProfile();

  Future<String> updateAvatar(Uint8List data);
}
