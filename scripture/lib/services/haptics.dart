import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';

/// Haptic feedback that respects the user's "haptics" setting.
///
/// Why not just [HapticFeedback]? Its impact/vibrate calls route through
/// Android's *touch-feedback* channel, which the OS silently suppresses when
/// the system "touch vibration" toggle is off (and many OEMs ship it off).
/// Driving the vibrator motor directly via the `vibration` plugin bypasses that
/// and is actually felt. We fall back to [HapticFeedback] when no controllable
/// vibrator is present (e.g. most iOS devices use the Taptic engine instead).
///
/// Code anywhere can call these without a BuildContext; the [enabled] flag is
/// kept in sync by SettingsProvider.
class Haptics {
  Haptics._();

  /// When false, every helper below is a no-op. Mirrors the persisted setting.
  static bool enabled = true;

  // Cached capability check so we don't query the platform on every tap.
  static bool _checked = false;
  static bool _hasVibrator = false;
  static bool _hasAmplitude = false;

  /// Probe the device once. Call during app start-up (after the setting loads).
  static Future<void> init() async {
    if (_checked) return;
    _checked = true;
    try {
      _hasVibrator = await Vibration.hasVibrator();
      if (_hasVibrator) {
        _hasAmplitude = await Vibration.hasAmplitudeControl();
      }
    } catch (_) {
      _hasVibrator = false;
    }
  }

  /// A short tap — advancing to the next verse or marking a reading done.
  static void light() => _buzz(duration: 35, amplitude: 160);

  /// A click — toggles like favorite / language.
  static void select() => _buzz(duration: 25, amplitude: 140);

  /// A distinct double-pulse — a meaningful completion (finishing a day's
  /// reading), so it feels different from an ordinary tap.
  static void success() {
    if (!enabled) return;
    if (_hasVibrator) {
      // Pattern is [wait, vibrate, wait, vibrate] in ms — a clear "da-dum".
      Vibration.vibrate(
        pattern: const [0, 60, 90, 110],
        intensities: _hasAmplitude ? const [0, 180, 0, 255] : const [],
      );
    } else {
      HapticFeedback.heavyImpact();
      Future.delayed(
          const Duration(milliseconds: 130), HapticFeedback.heavyImpact);
    }
  }

  static void _buzz({required int duration, required int amplitude}) {
    if (!enabled) return;
    if (_hasVibrator) {
      Vibration.vibrate(
        duration: duration,
        amplitude: _hasAmplitude ? amplitude : -1,
      );
    } else {
      HapticFeedback.mediumImpact();
    }
  }
}
