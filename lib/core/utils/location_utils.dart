// import 'package:geolocator/geolocator.dart';
//
// class LocationUtils {
//   static Future<bool> checkLocationPermission() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       return false;
//     }
//
//     LocationPermission permission = await Geolocator.checkPermission();
//     if (permission == LocationPermission.denied) {
//       permission = await Geolocator.requestPermission();
//       return permission == LocationPermission.whileInUse ||
//           permission == LocationPermission.always;
//     }
//
//     return permission == LocationPermission.whileInUse ||
//         permission == LocationPermission.always;
//   }
// }