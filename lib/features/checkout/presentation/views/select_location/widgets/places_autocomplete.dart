import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_maps/feature/presentation/manager/cubits/places_autocomplete_cubit/places_autocomplete_cubit.dart';
import 'package:test_maps/feature/presentation/manager/cubits/places_autocomplete_cubit/places_autocomplete_state.dart';
import 'package:test_maps/feature/presentation/views/select_location/widgets/custom_text_field.dart';
import 'package:test_maps/feature/presentation/views/select_location/widgets/predictions_list.dart';

class PlacesAutocomplete extends StatefulWidget {
  const PlacesAutocomplete({
    super.key,
    required this.onSelected,
    required this.sessionToken,
  });

  final Function(Map<String, dynamic>) onSelected;
  final String sessionToken;

  @override
  State<PlacesAutocomplete> createState() => _PlacesAutocompleteState();
}

class _PlacesAutocompleteState extends State<PlacesAutocomplete> {
  final TextEditingController _textEditingController = TextEditingController();

  @override
  void dispose() {
    _textEditingController.dispose();
    super.dispose();
  }

  void _clearPredictions() {
    _textEditingController.clear();
    context.read<PlacesAutocompleteCubit>().clearPredictions();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PlacesAutocompleteCubit, PlacesAutocompleteState>(
      listener: (context, state) {
        if (state is PlacesAutocompleteFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        return Column(
          children: [
            CustomTextField(
              controller: _textEditingController,
              hintText: "Search for places",
              isLoading: state is PlacesAutocompleteLoading,
              onClear: _clearPredictions,
              onChanged: (input) => context.read<PlacesAutocompleteCubit>()
                  .searchPlaces(input, widget.sessionToken),
            ),
            if (state is PlacesAutocompleteSuccess)
              PredictionsList(
                predictions: state.predictions,
                onPredictionSelected: widget.onSelected,
                clearPredictions: _clearPredictions,
              ),
          ],
        );
      },
    );
  }
}