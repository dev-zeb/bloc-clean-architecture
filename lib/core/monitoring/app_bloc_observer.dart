import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

class AppBlocObserver extends BlocObserver {
  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);

    log(
      '[BLOC CREATED] ${bloc.runtimeType}',
      name: 'BlocObserver',
    );
  }

  @override
  void onClose(BlocBase bloc) {
    log(
      '[BLOC CLOSED] ${bloc.runtimeType}',
      name: 'BlocObserver',
    );

    super.onClose(bloc);
  }

  @override
  void onEvent(Bloc bloc, Object? event) {
    super.onEvent(bloc, event);

    log(
      '[EVENT] ${bloc.runtimeType} -> $event',
      name: 'BlocObserver',
    );
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);

    log(
      '[CHANGE] ${bloc.runtimeType}\n'
      'Current: ${change.currentState}\n'
      'Next: ${change.nextState}',
      name: 'BlocObserver',
    );
  }

  @override
  void onTransition(Bloc bloc, Transition transition) {
    super.onTransition(bloc, transition);

    log(
      '[TRANSITION] ${bloc.runtimeType}\n'
      'Event: ${transition.event}\n'
      'Current: ${transition.currentState}\n'
      'Next: ${transition.nextState}',
      name: 'BlocObserver',
    );
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    log(
      '[ERROR] ${bloc.runtimeType} -> $error',
      name: 'BlocObserver',
      error: error,
      stackTrace: stackTrace,
    );

    super.onError(bloc, error, stackTrace);
  }
}
