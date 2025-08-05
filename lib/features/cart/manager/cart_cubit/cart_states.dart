import 'package:equatable/equatable.dart';

import '../../data/models/cart_product_model.dart';

abstract class CartState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CartLoading extends CartState {}

class CartSuccess extends CartState {
  final Map<CartProductModel, int> cartItems;

  CartSuccess(this.cartItems);

  @override
  List<Object?> get props => [cartItems];
}

class CartError extends CartState {
  final String message;

  CartError(this.message);

  @override
  List<Object?> get props => [message];
}