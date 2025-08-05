import 'dart:convert';
import 'package:http/http.dart' as http;

// class PlacesRemoteDataSource {
//   final String apiKey;
//
//   PlacesRemoteDataSource({required this.apiKey});
//
//   Future<Map<String, dynamic>> getPlaceDetails(String placeId) async {
//
//     final uri = Uri.parse(
//       '${PlacesApiConfig.baseUrl}${PlacesApiConfig.detailsPath}?'
//       'place_id=$placeId&key=$apiKey',
//     );
//     final response = await http.get(uri);
//
//     if (response.statusCode == 200) {
//       return json.decode(response.body);
//     } else {
//       throw Exception('Failed to fetch place details');
//     }
//   }
//
//   Future<List<Map<String, dynamic>>> autocomplete(
//     String input,
//     String sessionToken,
//   ) async {
//
//     final uri = Uri.parse(
//       '${PlacesApiConfig.baseUrl}${PlacesApiConfig.autocompletePath}?'
//       'input=$input&key=$apiKey&sessiontoken=$sessionToken&components=${PlacesApiConfig.countryComponent}',
//     );
//
//     final response = await http.get(uri);
//
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return List<Map<String, dynamic>>.from(data['predictions']);
//     } else {
//       throw Exception('Failed to fetch autocomplete results');
//     }
//   }
// }