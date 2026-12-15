import 'dart:typed_data';

import 'package:around/features/auth/application/auth_repository.dart';
import 'package:around/features/auth/data/auth_repository_provider.dart';
import 'package:around/features/profile/application/profile_repository.dart';
import 'package:around/features/profile/application/proflle_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:platform_image_converter/platform_image_converter.dart';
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

  @override
  Future<String> updateAvatar(Uint8List data) async {
    if (!authRepository.isLoggedIn()) {
      throw Exception("Unauthenticated");
    }

    final resizedData = await ImageConverter.convert(
      inputData: data,
      format: OutputFormat.png,
      resizeMode: const FitResizeMode(width: 1200, height: 1200),
    );

    final user = supabase.auth.currentUser!;
    final String _ = await supabase.storage
        .from('avatars')
        .uploadBinary(
          '${user.id}/avatar.png',
          resizedData,
          fileOptions: const FileOptions(upsert: true),
        );

    final avatarUrl = supabase.storage
        .from("avatars")
        .getPublicUrl('${user.id}/avatar.png');
    await supabase
        .from("profiles")
        .update({
          "avatar_url": avatarUrl,
        })
        .eq("id", user.id);

    return avatarUrl;
  }
}

final profileRepositoryProvider = Provider(
  (ref) => _ProfileRepository(authRepository: ref.read(authRepositoryProvider)),
);
