import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'providers/settings_provider.dart';
import 'screens/main_shell.dart';
import 'screens/onboarding_screen.dart';
import 'services/route_observer.dart';
import 'theme/app_theme.dart';
import 'widgets/app_tour.dart';

class ScriptureApp extends StatelessWidget {
  const ScriptureApp({super.key});

  @override
  Widget build(BuildContext context) {
    final night = context.select<SettingsProvider, bool>((s) => s.nightMode);
    return MaterialApp(
      title: 'Scripture',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: night ? ThemeMode.dark : ThemeMode.light,
      debugShowCheckedModeBanner: false,
      navigatorObservers: [rootRouteObserver],
      // Keep the status / navigation bar icons readable on either theme.
      builder: (context, child) {
        final colors = context.colors;
        final iconBrightness = night ? Brightness.light : Brightness.dark;
        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle(
            statusBarColor: Colors.transparent,
            statusBarIconBrightness: iconBrightness,
            statusBarBrightness: night ? Brightness.dark : Brightness.light,
            systemNavigationBarColor: colors.bg,
            systemNavigationBarIconBrightness: iconBrightness,
          ),
          child: child!,
        );
      },
      home: const _AppGate(),
    );
  }
}

/// Decides at startup whether to show onboarding or jump straight to the app.
class _AppGate extends StatefulWidget {
  const _AppGate();

  @override
  State<_AppGate> createState() => _AppGateState();
}

class _AppGateState extends State<_AppGate> {
  bool? _showOnboarding;
  bool _tourPending = false;

  @override
  void initState() {
    super.initState();
    _check();
  }

  Future<void> _check() async {
    final prefs = await SharedPreferences.getInstance();
    final complete =
        prefs.getBool(OnboardingScreen.completedPreference) ?? false;
    if (!mounted) return;
    setState(() {
      _showOnboarding = !complete;
      _tourPending = prefs.getBool(AppTour.pendingPreference) ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_showOnboarding == null) {
      // The splash has just faded out; avoid flashing a spinner for the
      // moment it takes to read one preference.
      return Scaffold(backgroundColor: context.colors.bg);
    }
    return _showOnboarding!
        ? const OnboardingScreen()
        : MainShell(withTour: _tourPending);
  }
}
