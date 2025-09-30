
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../data/app_data.dart';

class InteractiveMapScreen extends StatefulWidget {
  const InteractiveMapScreen({super.key});

  @override
  State<InteractiveMapScreen> createState() => _InteractiveMapScreenState();
}

class _InteractiveMapScreenState extends State<InteractiveMapScreen> {
  final LatLng _initialPosition = const LatLng(27.5330, 88.5122);
  final Set<Marker> _markers = {};

  @override
  void initState() {
    super.initState();
    _addMonasteryMarkers();
  }

  void _addMonasteryMarkers() {
    for (var monastery in AppData.monasteries) {
      _markers.add(
        Marker(
          markerId: MarkerId(monastery.id),
          position: monastery.location,
          infoWindow: InfoWindow(
            title: monastery.name,
            snippet: monastery.description,
          ),
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueViolet),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Interactive Monastery Map'),
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: _initialPosition,
          zoom: 9,
        ),
        markers: _markers,
      ),
    );
  }
}
