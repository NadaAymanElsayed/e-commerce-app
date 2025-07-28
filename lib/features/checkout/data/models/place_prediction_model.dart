import 'package:markiti_store/features/checkout/domain/%20entities/place_prediction_entity.dart';

class PlacePredictionModel extends PlacePredictionEntity {
  const PlacePredictionModel({
    required super.placeId,
    required super.description,
  });

  factory PlacePredictionModel.fromJson(Map<String, dynamic> json) {
    return PlacePredictionModel(
      placeId: json['place_id'],
      description: json['description'],
    );
  }
}
