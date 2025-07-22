import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/core/utils/app_strings.dart';
import 'package:markiti_store/features/auth/login/data/login_service.dart';
import 'package:meta/meta.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginService loginService = LoginService.getInstance();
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
