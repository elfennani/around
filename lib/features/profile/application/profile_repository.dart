import 'package:around/features/profile/application/proflle_state.dart';

abstract class ProfileRepository {
  Future<ProfileState> getProfile();
}
