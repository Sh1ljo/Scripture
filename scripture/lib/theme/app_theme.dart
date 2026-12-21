import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// The semantic colours of the app, one set per theme. Read them with
/// `context.colors.ink` etc. instead of hard-coding black/white, so the whole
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

  /// Destructive actions.
  final Color danger;

  const AppColors({
    required this.bg,
    required this.ink,
    required this.muted,
    required this.line,
    required this.surface,
    required this.outline,
    required this.danger,
  });

  /// White page, black text.
  static const light = AppColors(
    bg: AppTheme.pureWhite,
    ink: AppTheme.pureBlack,
    muted: Color(0xFF6B6B70),
    line: Color(0xFFE5E5EA),
    surface: Color(0xFFF5F5F7),
    outline: Color(0xFFC7C7CC),
    danger: Color(0xFFC62828),
  );

  /// Night mode: pure black for OLED screens, white text.
  static const dark = AppColors(
    bg: AppTheme.pureBlack,
    ink: AppTheme.pureWhite,
    muted: AppTheme.coolGrey,
    line: AppTheme.deepZinc,
    surface: AppTheme.darkSurface,
    outline: AppTheme.outlineVariant,
    danger: AppTheme.redAccent,
  );

  @override
  AppColors copyWith({
    Color? bg,
    Color? ink,
    Color? muted,
    Color? line,
    Color? surface,
    Color? outline,
    Color? danger,
  }) {
    return AppColors(
      bg: bg ?? this.bg,
      ink: ink ?? this.ink,
      muted: muted ?? this.muted,
      line: line ?? this.line,
      surface: surface ?? this.surface,
      outline: outline ?? this.outline,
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
      danger: Color.lerp(danger, other.danger, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}

class AppTheme {
  // The raw night-mode palette. Prefer `context.colors` in widgets; these stay
  // for the few places that are always dark (e.g. the focus-mode overlay).
  static const Color pureBlack = Color(0xFF000000);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color coolGrey = Color(0xFF8E8E93);
  static const Color deepZinc = Color(0xFF1C1C1E);
  static const Color darkSurface = Color(0xFF131313);
  static const Color outlineVariant = Color(0xFF444748);
  static const Color redAccent = Color(0xFFFF6B6B);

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
          fontWeight: FontWeight.w300,
          letterSpacing: 0.2,
        ),
        // Small labels
        labelSmall: GoogleFonts.inter(
          color: c.muted,
          fontSize: 10,
          fontWeight: FontWeight.w400,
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
