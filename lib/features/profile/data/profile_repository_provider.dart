import 'package:around/features/auth/application/auth_repository.dart';
import 'package:around/features/auth/data/auth_repository_provider.dart';
import 'package:around/features/profile/application/profile_repository.dart';
import 'package:around/features/profile/application/proflle_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _ProfileRepository implements ProfileRepository {
  final SupabaseClient supabase = Supabase.instance.client;
  final AuthRepository authRepository;

  new({required this.authRepository});

  @override
  Future<ProfileState> getProfile() async {
    if (!authRepository.isLoggedIn()) {
      return ProfileUnauthenticated();
    }

    final user = supabase.auth.currentUser!;
    final profile = await supabase.from("profiles").select().single();

    return ProfileAuthenticated.fromJson(profile, user.email!);
  }
}

final profileRepositoryProvider = Provider(
  (ref) => _ProfileRepository(authRepository: ref.read(authRepositoryProvider)),
);
