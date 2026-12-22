import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// The semantic colours of the app, one set per theme. Read them with
/// `context.colors.ink` etc. instead of hard-coding colours, so the whole
/// UI follows the light / night switch.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  /// Page background.
  final Color bg;

  /// Primary text, icons and active controls (the opposite of [bg]).
  final Color ink;

  /// Secondary text, hints, inactive icons.
  final Color muted;

  /// Hairline dividers and borders.
  final Color line;

  /// Raised surfaces: cards, dialogs, input fields.
  final Color surface;

  /// Slightly stronger outlines than [line] (decorative rules, borders).
  final Color outline;

  /// The one accent: the heart, the active tab, progress and the short rules
  /// beside a reference. Everything else stays [ink] or [muted].
  final Color accent;

  /// Destructive actions.
  final Color danger;

  const AppColors({
    required this.bg,
    required this.ink,
    required this.muted,
    required this.line,
    required this.surface,
    required this.outline,
    required this.accent,
    required this.danger,
  });

  /// Warm paper, dark brown-black ink.
  static const light = AppColors(
    bg: Color(0xFFFAF6EE),
    ink: Color(0xFF231F1A),
    muted: Color(0xFF6E665A),
    line: Color(0xFFE6DECF),
    surface: Color(0xFFF3EDE1),
    outline: Color(0xFFCFC5B3),
    accent: Color(0xFF8A3B2E),
    danger: Color(0xFFC62828),
  );

  /// Night mode: warm charcoal, cream text.
  static const dark = AppColors(
    bg: Color(0xFF151310),
    ink: Color(0xFFEAE3D7),
    muted: Color(0xFF9C9386),
    line: Color(0xFF2C2823),
    surface: Color(0xFF1E1B17),
    outline: Color(0xFF4A443C),
    accent: Color(0xFFD08A6E),
    danger: Color(0xFFFF6B6B),
  );

  @override
  AppColors copyWith({
    Color? bg,
    Color? ink,
    Color? muted,
    Color? line,
    Color? surface,
    Color? outline,
    Color? accent,
    Color? danger,
  }) {
    return AppColors(
      bg: bg ?? this.bg,
      ink: ink ?? this.ink,
      muted: muted ?? this.muted,
      line: line ?? this.line,
      surface: surface ?? this.surface,
      outline: outline ?? this.outline,
      accent: accent ?? this.accent,
      danger: danger ?? this.danger,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      bg: Color.lerp(bg, other.bg, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      line: Color.lerp(line, other.line, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}

class AppTheme {
  static ThemeData get lightTheme => _build(AppColors.light, Brightness.light);
  static ThemeData get darkTheme => _build(AppColors.dark, Brightness.dark);

  static ThemeData _build(AppColors c, Brightness brightness) {
    final scheme = brightness == Brightness.dark
        ? ColorScheme.dark(
            primary: c.ink,
            onPrimary: c.bg,
            surface: c.surface,
            onSurface: c.ink,
            onSurfaceVariant: c.muted,
            outline: c.muted,
            outlineVariant: c.outline,
            error: const Color(0xFFFFB4AB),
          )
        : ColorScheme.light(
            primary: c.ink,
            onPrimary: c.bg,
            surface: c.surface,
            onSurface: c.ink,
            onSurfaceVariant: c.muted,
            outline: c.muted,
            outlineVariant: c.outline,
            error: c.danger,
          );

    return ThemeData(
      brightness: brightness,
      scaffoldBackgroundColor: c.bg,
      primaryColor: c.ink,
      colorScheme: scheme,
      extensions: [c],
      // Set text theme using Playfair Display for Scripture and Inter for UI
      textTheme: TextTheme(
        // Large title for scripture
        displayLarge: GoogleFonts.crimsonPro(
          color: c.ink,
          fontSize: 48,
          fontWeight: FontWeight.bold,
          letterSpacing: -0.02,
        ),
        // Screen titles
        headlineLarge: GoogleFonts.crimsonPro(
          color: c.ink,
          fontSize: 32,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.15,
        ),
        // Secondary title
        headlineMedium: GoogleFonts.crimsonPro(
          color: c.ink,
          fontSize: 28,
          fontWeight: FontWeight.w600,
        ),
        // Primary Scripture reading text
        bodyLarge: GoogleFonts.crimsonPro(
          color: c.ink,
          fontSize: 22,
          height: 1.8,
          fontWeight: FontWeight.w400,
        ),
        // Label for UI buttons
        labelLarge: GoogleFonts.inter(
          color: c.ink,
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
        ),
        // Metadata / Reference labels
        labelMedium: GoogleFonts.inter(
          color: c.muted,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.2,
        ),
        // Small labels
        labelSmall: GoogleFonts.inter(
          color: c.muted,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.05,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.bg,
        foregroundColor: c.ink,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      dividerTheme: DividerThemeData(
        color: c.line,
        thickness: 0.5,
        space: 0,
      ),
      // Strictly square button style
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: c.ink,
          side: BorderSide(color: c.ink, width: 1),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        ),
      ),
      iconTheme: IconThemeData(
        color: c.muted,
        size: 24,
      ),
    );
  }
}
