import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:material_ui/material_ui.dart';

/// Wraps [home] in a [ProviderScope] the way the app does, without retries so
/// failures show up immediately.
Widget makeTestableWidget(
  Widget home, {
  List<Override> overrides = const [],
  RouteFactory? onGenerateRoute,
}) {
  return ProviderScope(
    overrides: overrides,
    retry: (retryCount, error) => null,
    child: MaterialApp(home: home, onGenerateRoute: onGenerateRoute),
  );
}

/// A future that never completes, to keep a provider in its loading state.
Future<T> pending<T>() => Completer<T>().future;

Route<dynamic> echoRoute(RouteSettings settings) => MaterialPageRoute(
  builder: (_) => Text('route ${settings.name} ${settings.arguments}'),
);
