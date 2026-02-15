import 'package:bloc/bloc.dart';

import 'logger.dart';

/// Global BLoC observer for logging.
///
/// Keep it lightweight to avoid excessive noise in production logs.
class AppBlocObserver extends BlocObserver {
  AppBlocObserver({
    required ILogger logger,
    this.logEvents = true,
    this.logTransitions = true,
  }) : _logger = logger;

  final ILogger _logger;
  final bool logEvents;
  final bool logTransitions;

  @override
  void onEvent(Bloc bloc, Object? event) {
    if (logEvents) {
      _logger.m('${bloc.runtimeType} event=$event');
    }
    super.onEvent(bloc, event);
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    if (logTransitions) {
      _logger.m('${bloc.runtimeType} transition=$transition');
    }
    super.onTransition(bloc, transition);
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    _logger.e(error, stackTrace, message: '${bloc.runtimeType} onError');
    super.onError(bloc, error, stackTrace);
  }
}

