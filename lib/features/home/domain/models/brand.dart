import 'package:equatable/equatable.dart';

class Brand extends Equatable {
  final String name;
  final String logoUrl;

  const Brand({required this.name, required this.logoUrl});

  @override
  List<Object?> get props => [name, logoUrl];
}
