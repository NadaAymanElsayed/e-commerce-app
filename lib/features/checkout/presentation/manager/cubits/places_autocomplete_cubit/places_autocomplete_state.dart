import 'package:equatable/equatable.dart';

abstract class PlacesAutocompleteState extends Equatable {
  const PlacesAutocompleteState();

  @override
  List<Object> get props => [];
}

class PlacesAutocompleteInitial extends PlacesAutocompleteState {}

class PlacesAutocompleteLoading extends PlacesAutocompleteState {}

class PlacesAutocompleteSuccess extends PlacesAutocompleteState {
  final List<Map<String, dynamic>> predictions;

  const PlacesAutocompleteSuccess(this.predictions);

  @override
  List<Object> get props => [predictions];
}

class PlacesAutocompleteFailure extends PlacesAutocompleteState {
  final String message;

  const PlacesAutocompleteFailure(this.message);

  @override
  List<Object> get props => [message];
}

class PlacesAutocompleteEmpty extends PlacesAutocompleteState {}
