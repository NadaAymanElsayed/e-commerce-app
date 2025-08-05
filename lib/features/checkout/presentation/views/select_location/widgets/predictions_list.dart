import 'package:flutter/material.dart';

// class PredictionsList extends StatelessWidget {
//   const PredictionsList({
//     super.key,
//     required this.predictions,
//     required this.onPredictionSelected,
//     required this.clearPredictions,
//   });
//
//   final List<Map<String, dynamic>> predictions;
//   final Function(Map<String, dynamic>) onPredictionSelected;
//   final VoidCallback clearPredictions;
//
//   @override
//   Widget build(BuildContext context) {
//     return ListView.builder(
//       shrinkWrap: true,
//       itemCount: predictions.length,
//       itemBuilder: (context, index) {
//         final prediction = predictions[index];
//         return ListTile(
//           title: Text(prediction[PlacesApiConfig.descriptionOfPredication]),
//           onTap: () {
//             onPredictionSelected(prediction);
//             clearPredictions();
//           },
//         );
//       },
//     );
//   }
// }
