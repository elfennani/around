import 'dart:typed_data';

import 'package:around/features/profile/data/profile_provider.dart';
import 'package:around/features/profile/data/profile_repository_provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

final updateAvatarMutation = Mutation();

Future<void> updateAvatarTransaction(
  WidgetRef ref,
  MutationTransaction tx,
) async {
  final picker = ImagePicker();
  final XFile? image = await picker.pickImage(source: ImageSource.gallery);

  if (image == null) {
    return;
  }

  final bytes = await image.readAsBytes();

  final repo = tx.get(profileRepositoryProvider);
  final avatarUrl = await repo.updateAvatar(bytes);

  ref.invalidate(profileProvider, asReload: true);

  CachedNetworkImage.evictFromCache(avatarUrl);
}
