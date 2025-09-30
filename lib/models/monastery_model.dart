import 'package:google_maps_flutter/google_maps_flutter.dart';

class Monastery {
  final String id;
  final String name;
  final String description;
  final String imageAsset;
  final int establishmentYear;
  final String significance;
  final LatLng location;

  const Monastery({
    required this.id,
    required this.name,
    required this.description,
    required this.imageAsset,
    required this.establishmentYear,
    required this.significance,
    required this.location,
  });
}
