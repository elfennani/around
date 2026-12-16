import 'dart:typed_data';

import 'package:around/features/events/application/models/venue_selection.dart';
import 'package:around/shared/models/category.dart';
import 'package:flutter_riverpod/experimental/mutation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final saveEventMutation = Mutation<void>();

Future<void> saveEventTransaction(
  WidgetRef ref,
  MutationTransaction tx, {
  required List<Uint8List> imagesData,
  required String title,
  required String description,
  required Category category,
  required int price,
  required String website,
  required DateTime startsAt,
  required VenueSelection venueSelection,
}) async {

}
