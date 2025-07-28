import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/features/checkout/domain/use_cases/search_places.dart';
import 'places_autocomplete_state.dart';

class PlacesAutocompleteCubit extends Cubit<PlacesAutocompleteState> {
  PlacesAutocompleteCubit({required this.searchPlacesUseCase})
    : super(PlacesAutocompleteInitial());

  final SearchPlaces searchPlacesUseCase;

  Future<void> searchPlaces(String input, String sessionToken) async {
    if (input.isEmpty) {
      emit(PlacesAutocompleteEmpty());
      return;
    }

    emit(PlacesAutocompleteLoading());

    final result = await searchPlacesUseCase(input, sessionToken);

    result.fold((failure) => emit(PlacesAutocompleteFailure(failure.message)), (
      predictions,
    ) {
      if (predictions.isEmpty) {
        emit(PlacesAutocompleteEmpty());
      } else {
        emit(PlacesAutocompleteSuccess(predictions));
      }
    });
  }

  void clearPredictions() {
    emit(PlacesAutocompleteEmpty());
  }
}
