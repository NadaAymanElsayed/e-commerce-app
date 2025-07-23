import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:markiti_store/core/services/get_it_service.dart';
import 'package:markiti_store/core/utils/app_strings.dart';
import 'package:meta/meta.dart';

import '../../../../../core/services/firebase_auth_services.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  FirebaseAuthServices loginService = GetIt.instance.get<FirebaseAuthServices>();
  LoginCubit() : super(LoginInitial());
  static LoginCubit get(context)=>BlocProvider.of(context);
  void loginWithEmailAndPassword(String email,String password)async{
    emit(LoginLoading());
   final result=await loginService.loginWithEmailAndPassword(email, password);
   result.fold((error) =>emit(LoginFailure(error)) , (r) => emit(LoginSuccess(StringManger.loginSuccess)),);

  }

  void loginWithGoogle()async{
    emit(LoginLoading());
  var result=await loginService.loginWithGoogle();
  result?.fold((error)=>emit(LoginFailure(error)), (success)=>emit(LoginSuccess(StringManger.loginSuccess)));
  }


  void loginWithFacebook()async{
    emit(LoginLoading());
  var result=await loginService.loginWithFacebook();
  result?.fold((error)=>emit(LoginFailure(error)), (success)=>emit(LoginSuccess(StringManger.loginSuccess)));
  }
}
