// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

import '../../../common/core/di/di_container.dart';
import '../bloc/splash_bloc.dart';
import '../widgets/splash_widget.dart';

class SplashScreen extends StatefulWidget {
  final Widget child;
  final Future<Resolver> Function() diSetup;

  const SplashScreen({
    super.key,
    required this.child,
    required this.diSetup,
  });

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  late final SplashBloc _bloc;
  @override
  void initState() {
    _bloc = SplashBloc(
      diSetup: widget.diSetup,
    )..add(SplashAddDependenciesEvent());
    super.initState();
  }

  @override
  void dispose() {
    _bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplashBloc, SplashState>(
      bloc: _bloc,
      builder: (context, state) {
        switch (state) {
          case SplashInitialState():
            return const SplashWidget();
          case SplashAddedDependenciesState():
            return Provider<Resolver>.value(
              value: state.container,
              child: widget.child,
            );
        }
      },
    );
  }
}
