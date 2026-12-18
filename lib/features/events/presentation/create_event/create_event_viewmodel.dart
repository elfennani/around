import 'dart:typed_data';

import 'package:around/features/auth/data/auth_repository_provider.dart';
import 'package:around/features/events/application/models/venue_selection.dart';
import 'package:around/features/events/application/repositories/event_repository.dart';
import 'package:around/features/events/data/event_repository_provider.dart';
import 'package:around/shared/models/category.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Since this is a viewmodel, it needs to be discarded as soon the screen is
/// destroyed. It shouldn't be cached.
final createEventViewModelProvider =
    NotifierProvider.autoDispose<CreateEventViewModel, CreateEventState>(
      CreateEventViewModel.new,
    );

class CreateEventViewModel extends Notifier<CreateEventState> {
  late EventRepository repo;

  @override
  CreateEventState build() {
    repo = ref.read(eventRepositoryProvider);
    final isAuthed = ref.read(authRepositoryProvider).isLoggedIn();

    if (!isAuthed) {
      return CreateEventStateUnauthenticated();
    }

    return CreateEventStateForm();
  }

  Future<void> submit({
    required List<Uint8List> imagesData,
    required String title,
    required String description,
    required Category category,
    required int price,
    required String website,
    required DateTime startsAt,
    required VenueSelection venueSelection,
  }) async {
    print("submitting");
    try {
      final uploadState = CreateEventStateUploading(
        progress: 0,
        total: imagesData.length,
      );
      print("Setting State");
      state = uploadState;
      print("State set");
      List<String> uploaded = [];

      for (final image in imagesData.asMap().entries) {
        print("Uploading image ${image.key}/${imagesData.length}");
        uploaded.add(await repo.uploadEventImage(image.value));
        state = uploadState.copyWith(progress: image.key + 1);
      }

      state = CreateEventStateSaving();

      final venue = switch (venueSelection) {
        VenueSelectionProposal(
          :final nameController,
          :final addressController,
          :final city,
          :final latitude,
          :final longitude,
        ) =>
          await repo.createVenue(
            name: nameController.text,
            address: addressController.text,
            city: city!,
            latitude: latitude!,
            longitude: longitude!,
          ),

        VenueSelectionExisting(venue: final existing) => existing!,
      };

      await repo.createEvent(
        images: uploaded,
        title: title,
        description: description,
        category: category,
        price: price,
        website: website,
        startsAt: startsAt,
        venue: venue,
      );

      state = CreateEventStateSuccess();
    } on Exception catch (e) {
      state = CreateEventStateError(error: e);
    }
  }
}

sealed class CreateEventState {}

class CreateEventStateUnauthenticated extends CreateEventState {}

class CreateEventStateForm extends CreateEventState {}

class CreateEventStateUploading extends CreateEventState {
  final int progress;
  final int total;

  new({required this.progress, required this.total});

  CreateEventStateUploading copyWith({int? progress, int? total}) {
    return CreateEventStateUploading(
      progress: progress ?? this.progress,
      total: total ?? this.total,
    );
  }
}

class CreateEventStateSaving extends CreateEventState {}

class CreateEventStateSuccess extends CreateEventState {}

class CreateEventStateError extends CreateEventState {
  final Exception error;

  new({required this.error});
}
