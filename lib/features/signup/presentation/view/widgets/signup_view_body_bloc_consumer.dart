import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/core/helper_functions/build_snack_bar.dart';
import 'package:markiti_store/features/signup/manager/cubits/signup_cubit/signup_cubit.dart';
import 'package:markiti_store/features/signup/presentation/view/widgets/signup_view_body.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class SignupViewBodyBlocConsumer extends StatelessWidget {
  const SignupViewBodyBlocConsumer({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SignupCubit, SignupState>(
      listener: (context, state) {

        if (state is SignupSuccess) {
          buildSnackBar(context, 'Your account has been created successfully');

        } else if (state is SignupFailure) {
          buildSnackBar(context, state.errMessage);
        }
      },
      builder: (context, state) {
        return ModalProgressHUD(
          inAsyncCall: state is SignupLoading ? true : false,
          child: SafeArea(child: SignupViewBody()),
        );
      },
    );
  }
}