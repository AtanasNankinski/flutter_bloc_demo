import 'package:flutter/material.dart';

import 'package:auto_route/annotations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/presentation/auth/cubit/auth_cubit.dart';

import 'package:flutter_bloc_demo/shared/components/base_scrollable_layout.dart';
import 'package:flutter_bloc_demo/shared/core/base/base_state.dart';
import 'package:flutter_bloc_demo/shared/extentions/text.dart';

@RoutePage()
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseScrollableLayout(
      title: Text("Login"), 
      child: BlocBuilder<AuthCubit, AuthState>(
        builder: (context, state) => Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ...switch(state.uiState) {
              UiState.normal => [
                ElevatedButton(
                  onPressed: () async {
                    await context.read<AuthCubit>().onAction(LoginEvent("test.email@test.com", "1234567890"));
                  }, 
                  child: Text("Login"),
                ),
              ],
              UiState.loading => [
                CircularProgressIndicator(),
              ],
              UiState.error => [
                ElevatedButton(
                  onPressed: () async {
                    await context.read<AuthCubit>().onAction(LoginEvent("test.email@test.com", "1234567890"));
                  }, 
                  child: Text("Login"),
                ),
                Text("Error Occured", style: context.largeError,)
              ],
            },
          ],
        ),
      ),
    );
  }
}