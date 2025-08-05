import 'package:markiti_store/features/checkout/domain/%20entities/place_details_entity.dart';

class PlaceDetailsModel extends PlaceDetailsEntity {
  const PlaceDetailsModel({
    required super.placeId,
    required super.address,
    required super.latitude,
    required super.longitude,
  });

  factory PlaceDetailsModel.fromJson(Map<String, dynamic> json) {
    final location = json['result']['geometry']['location'];

    return PlaceDetailsModel(
      placeId: json['result']['place_id'],
      address: json['result']['formatted_address'],
      latitude: location['lat']?.toDouble(),
      longitude: location['lng']?.toDouble(),
    );
  }
}
