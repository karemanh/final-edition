import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapPage extends StatelessWidget {
  final LatLng coordinates; // <-- الإحداثيات القادمة من النداء

  const MapPage({super.key, required this.coordinates});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("خريطة الموقع")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: coordinates, // <-- استخدام الإحداثيات المرسلة
          zoom: 16,
        ),
        markers: {
          Marker(
            markerId: const MarkerId('caseMarker'),
            position: coordinates,
            infoWindow: const InfoWindow(title: 'موقع المريض'),
          ),
        },
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
      ),
    );
  }
}