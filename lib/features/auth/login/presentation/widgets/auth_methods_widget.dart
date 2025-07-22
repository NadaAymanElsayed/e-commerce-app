import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:markiti_store/features/auth/login/data/login_service.dart';
import 'package:markiti_store/features/auth/login/presentation/view_model/login_cubit.dart';

import '../../../../../core/mangers/assets_manger.dart';

class AuthMethodsWidget extends StatelessWidget {
  const AuthMethodsWidget({super.key});


  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,


      children: [
        GestureDetector(onTap: (){
         LoginCubit.get(context).loginWithGoogle();
        },
            child: SvgPicture.asset(IconManger.googleIcon, width: 40.w, height: 40.h)),
        SizedBox(width: 16.w),
        GestureDetector(child: SvgPicture.asset(IconManger.appleIcon, width: 40.w, height: 40.h)),
        SizedBox(width: 16.w),
        GestureDetector(onTap: (){
          LoginCubit.get(context).loginWithFacebook();
        },
            child: SvgPicture.asset(IconManger.faceBookIcon, width: 40.w, height: 40.h)),
      ],)
    ;
  }
}
