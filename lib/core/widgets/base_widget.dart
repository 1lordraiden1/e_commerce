import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// A base widget that provides common functionality for all widgets in the application.
/// 
/// This widget can be used as a base for all widgets that need to interact with a BLoC.
/// It provides a convenient way to access the BLoC and handle its state changes.
/// 
/// Example usage:
/// ```dart
/// class MyWidget extends BaseWidget<MyBloc, MyState> {
///   const MyWidget({Key? key}) : super(key: key);
///   
///   @override
///   Widget buildWidget(BuildContext context, MyState state) {
///     return Text('Current state: ${state.toString()}');
///   }
/// }
/// ```
abstract class BaseWidget<B extends BlocBase<S>, S> extends StatelessWidget {
  const BaseWidget({Key? key}) : super(key: key);

  /// Builds the widget based on the current state.
  /// 
  /// This method should be implemented by subclasses to build the widget
  /// based on the current state of the BLoC.
  Widget buildWidget(BuildContext context, S state);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<B, S>(
      builder: (context, state) {
        return buildWidget(context, state);
      },
    );
  }
}

/// A base widget that provides common functionality for all stateful widgets in the application.
/// 
/// This widget can be used as a base for all stateful widgets that need to interact with a BLoC.
/// It provides a convenient way to access the BLoC and handle its state changes.
/// 
/// Example usage:
/// ```dart
/// class MyStatefulWidget extends BaseStatefulWidget<MyBloc, MyState> {
///   const MyStatefulWidget({Key? key}) : super(key: key);
///   
///   @override
///   BaseStatefulWidgetState<MyBloc, MyState> createState() => _MyStatefulWidgetState();
/// }
/// 
/// class _MyStatefulWidgetState extends BaseStatefulWidgetState<MyBloc, MyState> {
///   @override
///   Widget buildWidget(BuildContext context, MyState state) {
///     return Text('Current state: ${state.toString()}');
///   }
/// }
/// ```
abstract class BaseStatefulWidget<B extends BlocBase<S>, S> extends StatefulWidget {
  const BaseStatefulWidget({Key? key}) : super(key: key);

  @override
  BaseStatefulWidgetState<B, S> createState();
}

/// The state for a [BaseStatefulWidget].
abstract class BaseStatefulWidgetState<B extends BlocBase<S>, S> extends State<BaseStatefulWidget<B, S>> {
  /// Builds the widget based on the current state.
  /// 
  /// This method should be implemented by subclasses to build the widget
  /// based on the current state of the BLoC.
  Widget buildWidget(BuildContext context, S state);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<B, S>(
      builder: (context, state) {
        return buildWidget(context, state);
      },
    );
  }
}

/// A base widget that provides common functionality for all widgets that need to listen to BLoC events.
/// 
/// This widget can be used as a base for all widgets that need to listen to BLoC events
/// and perform actions based on those events.
/// 
/// Example usage:
/// ```dart
/// class MyWidget extends BaseListenerWidget<MyBloc, MyState, MyEvent> {
///   const MyWidget({Key? key}) : super(key: key);
///   
///   @override
///   Widget buildWidget(BuildContext context, MyState state) {
///     return Text('Current state: ${state.toString()}');
///   }
///   
///   @override
///   void onEvent(BuildContext context, MyEvent event) {
///     if (event is MySpecificEvent) {
///       // Handle the event
///     }
///   }
/// }
/// ```
abstract class BaseListenerWidget<B extends BlocBase<S>, S, E> extends StatelessWidget {
  const BaseListenerWidget({Key? key}) : super(key: key);

  /// Builds the widget based on the current state.
  /// 
  /// This method should be implemented by subclasses to build the widget
  /// based on the current state of the BLoC.
  Widget buildWidget(BuildContext context, S state);

  /// Handles BLoC events.
  /// 
  /// This method should be implemented by subclasses to handle BLoC events.
  void onEvent(BuildContext context, E event);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<B, S>(
      listener: (context, state) {
        if (state is E) {
          onEvent(context, state as E);
        }
      },
      builder: (context, state) {
        return buildWidget(context, state);
      },
    );
  }
}