import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

const _channel = MethodChannel('scripture/secure_screen');

/// Keeps the screen out of screenshots and the recent-apps preview. Android
/// only; on iOS PrivacyCover hides the preview instead.
Future<void> setSecureScreen(bool secure) async {
  if (defaultTargetPlatform != TargetPlatform.android) return;
  await _channel.invokeMethod<void>('set', secure);
}
