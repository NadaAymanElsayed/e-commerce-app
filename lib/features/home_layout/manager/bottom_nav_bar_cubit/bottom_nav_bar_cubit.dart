import 'package:flutter_bloc/flutter_bloc.dart';

import 'bottom_nav_bar_state.dart';

class BottomNavCubit extends Cubit<BottomNavState> {
  BottomNavCubit() : super(const BottomNavInitial(0)); // ابدأ بأول تاب (الهوم)

  void changeTab(int index) {
    if (index != state.currentIndex) {
      // عشان نتجنب الـ rebuild لو الـ index هو هو
      emit(BottomNavChanged(index));
    }
  }
}
