import 'package:flutter/material.dart';

import 'package:auto_route/annotations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/presentation/auth/cubit/auth_cubit.dart';

import 'package:flutter_bloc_demo/shared/components/base_scrollable_layout.dart';
import 'package:flutter_bloc_demo/shared/extentions/text.dart';
import 'package:flutter_bloc_demo/shared/router/router.dart';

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
            ...switch(state.status) {
              AuthStatus.normal => [
                ElevatedButton(
                  onPressed: () {
                    context.read<AuthCubit>().onAction(LoginEvent());
                    Routes.loggedIn.push(context);
                  }, 
                  child: Text("Login"),
                ),
              ],
              AuthStatus.loading => [
                CircularProgressIndicator(),
              ],
              AuthStatus.error => [
                ElevatedButton(
                  onPressed: () {
                    context.read<AuthCubit>().onAction(LoginEvent());
                    Routes.loggedIn.push(context);
                  }, 
                  child: Text("Login"),
                ),
                Text("Error Occured", style: context.largeError(),)
              ],
            },
          ],
        ),
      ),
    );
  }
}