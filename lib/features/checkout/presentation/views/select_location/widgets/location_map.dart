import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationMap extends StatelessWidget {
  const LocationMap({
    super.key,
    required this.initialPosition,
    required this.onMapCreated,
    this.onTap,
    required this.markerPosition,
    this.interactive = true,
  });

  final LatLng initialPosition;
  final Function(GoogleMapController) onMapCreated;
  final Function(LatLng)? onTap;
  final LatLng markerPosition;
  final bool interactive;

  @override
  Widget build(BuildContext context) {
    return GoogleMap(
      key: ValueKey(initialPosition),
      initialCameraPosition: CameraPosition(target: initialPosition, zoom: 17),
      onMapCreated: onMapCreated,
      onTap: onTap,
      markers: {
        Marker(markerId: const MarkerId("selected"), position: markerPosition),
      },
      zoomControlsEnabled: false,
      myLocationButtonEnabled: interactive,
      myLocationEnabled: interactive,
      gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
        Factory<OneSequenceGestureRecognizer>(() => EagerGestureRecognizer()),
      },
    );
  }
}
