import 'package:flutter/material.dart';

/// The app navigator's single observer.
///
/// Screens that need to react to being covered and uncovered again (the Today
/// screen celebrates a finished day the moment the reader pops back on top of
/// it) subscribe to this as their [RouteAware] observer.
final RouteObserver<PageRoute<void>> rootRouteObserver =
    RouteObserver<PageRoute<void>>();
