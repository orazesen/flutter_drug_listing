import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:helper_app/app/navigation/app_router.gr.dart';
import 'package:helper_app/presentation/cubits/splash/splash_cubit.dart';

@RoutePage()
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    final splashCubit = context.read<SplashCubit>();
    return BlocConsumer<SplashCubit, SplashState>(
      bloc: splashCubit..checkDatabase(),
      builder: (context, state) => const Center(
        child: CircularProgressIndicator(),
      ),
      listener: (context, state) {
        state.maybeWhen(
          orElse: () {},
          succeeded: () {
            context.router.replace(const HomeRoute());
          },
        );
      },
    );
  }
}
