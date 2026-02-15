// ignore_for_file: depend_on_referenced_packages

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../common/core/di/di_container.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final Future<Resolver> Function() diSetup;
  SplashBloc({
    required this.diSetup,
  }) : super(SplashInitialState()) {
    on<SplashEvent>((event, emit) {
      switch (event) {
        case SplashAddDependenciesEvent():
          return _addDependencies(event, emit);
      }
    });
  }

  Future<void> _addDependencies(
      SplashAddDependenciesEvent event, Emitter<SplashState> emit) async {
    final container = await diSetup();

    emit(SplashAddedDependenciesState(container));
  }
}
