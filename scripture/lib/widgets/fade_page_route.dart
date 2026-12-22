import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Opens a page the way the app's full-page moments open (see
/// completion_overlay.dart): the paper fades in and the page settles onto it.
class FadePageRoute<T> extends PageRouteBuilder<T> {
  static const _duration = Duration(milliseconds: 420);

  FadePageRoute({required WidgetBuilder builder})
      : super(
          transitionDuration: _duration,
          reverseTransitionDuration: _duration,
          pageBuilder: (context, _, __) => builder(context),
          transitionsBuilder: (context, animation, _, child) {
            if (MediaQuery.disableAnimationsOf(context)) return child;
            return FadeTransition(
              opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
              // Solid paper behind the page, so its edges never show while it
              // is still slightly smaller than the screen.
              child: ColoredBox(
                color: context.colors.bg,
                child: ScaleTransition(
                  scale: animation.drive(Tween(begin: .96, end: 1.0)
                      .chain(CurveTween(curve: Curves.easeOutCubic))),
                  child: child,
                ),
              ),
            );
          },
        );
}
