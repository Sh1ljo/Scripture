import 'package:flutter/material.dart';
import 'bootstrap.dart';
import 'providers/settings_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Settings load first: they're just a few preferences, and they decide
  // whether the splash screen is drawn light or dark. Everything else loads
  // behind the splash (see Bootstrap).
  final settingsProvider = SettingsProvider();
  await settingsProvider.init();

  runApp(Bootstrap(settings: settingsProvider));
}
