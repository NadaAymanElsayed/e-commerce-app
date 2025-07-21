import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:markiti_store/core/services/get_it_service.dart';
import 'package:markiti_store/features/signup/domain/repos/auth_repo.dart';
import 'package:markiti_store/features/signup/presentation/manager/cubits/signup_cubit/signup_cubit.dart';
import 'package:markiti_store/features/signup/presentation/view/widgets/signup_view_body_bloc_consumer.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignupCubit(getIt<AuthRepo>()),
      child: Scaffold(
        body: SafeArea(
          child: GestureDetector(
            onTap: () {
              FocusManager.instance.primaryFocus?.unfocus();
            },

            child: SignupViewBodyBlocConsumer(),
          ),
        ),
      ),
    );
  }
}