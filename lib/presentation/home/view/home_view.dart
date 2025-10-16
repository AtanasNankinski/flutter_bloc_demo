import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc_demo/presentation/auth/cubit/auth_cubit.dart';
import 'package:flutter_bloc_demo/presentation/home/cubit/home_cubit.dart';
import 'package:flutter_bloc_demo/shared/components/base_scrollable_layout.dart';
import 'package:flutter_bloc_demo/shared/core/base/base_bloc_builder.dart';
import 'package:flutter_bloc_demo/shared/extentions/iterable.dart';
import 'package:flutter_bloc_demo/shared/extentions/text.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final stateNotifier = context.read<HomeCubit>();
    final authState = context.watch<AuthCubit>();

    return BaseScrollableLayout(
      padding: EdgeInsets.all(16),
      title: Text("Home"),
      child: BaseBlocBuilder<HomeCubit, HomeState>(
        builder:(context, state) => 
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(child: Text(state.mainText, style: context.bodyLarge)),
              Text("Example text: ${state.exampleTextOne}", style: context.bodyMedium,),
              ElevatedButton(
                onPressed: () {
                  stateNotifier.onAction(HomeUiEvents.setTextOne);
                },
                child: Text("Set Example Text"),
              ),
              ElevatedButton(
                onPressed: () {
                  stateNotifier.onAction(HomeUiEvents.resetTextOne);
                },
                child: Text("Reset Example Text"),
              ),
              Divider(height: 2,),
              Expanded(
                child: BaseBlocBuilder<AuthCubit, AuthState>(
                  isLoadingGlobal: true,
                  builder: (context, state) => Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          context.read<AuthCubit>().onAction(LogoutEvent());
                        },
                        child: Text("Logout"),
                      ),
                      Text("The username is: ${authState.state.user?.username ?? ""}"),
                      Text("The email is: ${authState.state.user?.email ?? ""}"),
                    ],
                  ),
                ),
              ),
            ].divideWith(SizedBox(height: 16,)).toList(),
          ),
      ),
    );
  }
}