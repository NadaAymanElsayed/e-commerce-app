import 'package:geocoding/geocoding.dart';

class GeocodingUtils {
  static String formatAddress(Placemark place) {
    try {
      final addressParts = [
        place.street,
        place.subLocality,
        place.locality,
        place.administrativeArea,
        place.postalCode,
        place.country,
      ].where((part) => part != null && part.isNotEmpty);

      return addressParts.join(', ');

    } catch (e) {
      return [place.street, place.locality, place.country]
          .where((part) => part != null && part.isNotEmpty)
          .join(', ');
    }
  }
}