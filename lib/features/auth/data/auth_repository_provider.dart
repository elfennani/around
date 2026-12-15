import 'package:around/features/auth/application/auth_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _AuthRepositoryImpl extends AuthRepository {
  final supabase = Supabase.instance.client;

  @override
  Future<void> signIn(String email, String password) async {
    print("Logging in with $email");
    final AuthResponse res = await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  @override
  bool isLoggedIn() {
    return supabase.auth.currentSession != null;
  }

  @override
  Future<void> logOut() async {
    await supabase.auth.signOut();
  }
}

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => _AuthRepositoryImpl(),
);
