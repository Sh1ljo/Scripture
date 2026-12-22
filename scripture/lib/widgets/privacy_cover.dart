import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Blanks [child] while the app is not in front, so iOS doesn't show it in
/// the app switcher. Android handles this natively (see setSecureScreen).
class PrivacyCover extends StatefulWidget {
  final Widget child;

  const PrivacyCover({super.key, required this.child});

  @override
  State<PrivacyCover> createState() => _PrivacyCoverState();
}

class _PrivacyCoverState extends State<PrivacyCover> {
  late final AppLifecycleListener _listener;
  bool _covered = false;

  @override
  void initState() {
    super.initState();
    _listener = AppLifecycleListener(onStateChange: (state) {
      if (defaultTargetPlatform != TargetPlatform.iOS) return;
      setState(() => _covered = state != AppLifecycleState.resumed);
    });
  }

  @override
  void dispose() {
    _listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        widget.child,
        if (_covered) ColoredBox(color: context.colors.bg),
      ],
    );
  }
}
