import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapUtils {

  static LatLng extractLatLngFromPlaceDetails(Map<String, dynamic> details) {
    try {
      final location = details['result']['geometry']['location'];
      return LatLng(location['lat'], location['lng']);
    } catch (e) {
      throw FormatException('Invalid place details format: $e');
    }
  }

  static String extractAddressFromPlaceDetails(Map<String, dynamic> details) {
    try {
      return details['result']['formatted_address'] as String;
    } catch (e) {
      throw FormatException('Invalid address format: $e');
    }
  }

  static LatLng extractLatLngFromMap(Map<String, dynamic> place) {
    try {
      final location = place['geometry']['location'];
      return LatLng(location['lat'], location['lng']);
    } catch (e) {
      throw FormatException('Invalid map place format: $e');
    }
  }

  static String? extractPlaceId(Map<String, dynamic> place) {
    try {
      return place['place_id'] as String?;
    } catch (e) {
      throw FormatException('Invalid place ID format: $e');
    }
  }
}