import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

@immutable
abstract class BottomNavState extends Equatable {
  final int currentIndex; // الـ index بتاع الـ tab اللي مفتوحة حالياً
  const BottomNavState(this.currentIndex);

  @override
  List<Object> get props => [currentIndex];
}

class BottomNavInitial extends BottomNavState {
  const BottomNavInitial(super.currentIndex);
}

class BottomNavChanged extends BottomNavState {
  const BottomNavChanged(int newIndex) : super(newIndex);
}
