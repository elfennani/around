import 'package:flutter/cupertino.dart';

import '../../../../shared/models/city.dart';
import '../../../../shared/models/venue.dart';

sealed class VenueSelection {}

class VenueSelectionProposal extends VenueSelection {
  final double? latitude;
  final double? longitude;
  late final TextEditingController nameController;
  late final TextEditingController addressController;
  final City? city;

  new({this.latitude, this.longitude, this.city}) {
    nameController = TextEditingController();
    addressController = TextEditingController();
  }

  /// This is solely for `copyWith` to keep the same reference to the state
  /// of each text fields instead of recreating the controllers. This is terrible
  /// design obviously but it is supposed to be used in a single place so no need
  /// to worry about it.
  VenueSelectionProposal._withControllers({
    this.latitude,
    this.longitude,
    this.city,
    required this.nameController,
    required this.addressController,
  });

  VenueSelectionProposal copyWith({
    double? latitude,
    double? longitude,
    City? city,
  }) {
    var newValue = VenueSelectionProposal._withControllers(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      city: city ?? this.city,
      nameController: nameController,
      addressController: addressController,
    );

    return newValue;
  }
}

class VenueSelectionExisting extends VenueSelection {
  final Venue? venue;

  VenueSelectionExisting({this.venue});
}
