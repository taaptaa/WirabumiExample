// Design tokens ported from the WIRABUMI design system
// (_ds/wirabumi-design-system-.../tokens/*.css).
import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

/// Color tokens (tokens/colors.css).
class WbColors {
  WbColors._();

  static const blue600 = Color(0xFF2563EB);
  static const blue700 = Color(0xFF1D4ED8);
  static const blue100 = Color(0xFFDBEAFE);

  static const green500 = Color(0xFF22C55E);
  static const lime500 = Color(0xFF84CC16);
  static const amber500 = Color(0xFFF59E0B);
  static const red500 = Color(0xFFEF4444);

  static const slate50 = Color(0xFFF8FAFC);
  static const slate100 = Color(0xFFF1F5F9);
  static const slate200 = Color(0xFFE5E7EB);
  static const slate300 = Color(0xFFCBD5E1);
  static const slate400 = Color(0xFF94A3B8);
  static const slate500 = Color(0xFF64748B);
  static const slate900 = Color(0xFF0F172A);

  static const white = Color(0xFFFFFFFF);

  static const bgDefault = slate50;
  static const surfaceDefault = white;
  static const borderDefault = slate200;
  static const textPrimary = slate900;
  static const textSecondary = slate500;

  static const actionPrimary = blue600;
  static const actionPrimaryPressed = blue700;
  static const actionPrimaryContainer = blue100;

  static const statusSuccess = green500;
  static const statusWarning = amber500;
  static const statusDanger = red500;

  static const scoreExcellent = green500;
  static const scoreGood = lime500;
  static const scoreFair = amber500;
  static const scorePoor = red500;

  static const iconInactive = slate400;
  static const hoverOverlay = slate100;

  static const opacityDisabled = 0.38;
  static const opacityOverlay = 0.4;

  // Used by a couple of inline "pending" surfaces in the design (#FEF3C7 / #92400E).
  static const amberSurface = Color(0xFFFEF3C7);
  static const amberText = Color(0xFF92400E);
}

/// Spacing tokens (tokens/spacing.css).
class WbSpace {
  WbSpace._();

  static const xxs = 4.0;
  static const xs = 8.0;
  static const sm = 12.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
  static const xxl = 48.0;

  static const gridMargin = 16.0;
  static const bottomNavHeight = 64.0;
  static const topAppBarHeight = 56.0;
}

/// Radius tokens (tokens/radius.css).
class WbRadius {
  WbRadius._();

  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 24.0;
  static const full = 999.0;
}

/// Elevation tokens (tokens/elevation.css), tinted off slate-900.
class WbElevation {
  WbElevation._();

  static const List<BoxShadow> none = [];

  static const List<BoxShadow> e1 = [
    BoxShadow(color: Color(0x0F0F172A), blurRadius: 3, offset: Offset(0, 1)),
  ];

  static const List<BoxShadow> e2 = [
    BoxShadow(color: Color(0x140F172A), blurRadius: 6, offset: Offset(0, 2)),
  ];

  static const List<BoxShadow> e3 = [
    BoxShadow(color: Color(0x1A0F172A), blurRadius: 12, offset: Offset(0, 4)),
  ];
}

/// Typography tokens (tokens/typography.css) — font family Plus Jakarta Sans.
class WbText {
  WbText._();

  static TextStyle get _base => GoogleFonts.plusJakartaSans();

  static TextStyle get display => _base.copyWith(
        fontSize: 32,
        height: 40 / 32,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.5 / 100 * 32,
        color: WbColors.textPrimary,
      );

  static TextStyle get headline => _base.copyWith(
        fontSize: 24,
        height: 32 / 24,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.25 / 100 * 24,
        color: WbColors.textPrimary,
      );

  static TextStyle get title => _base.copyWith(
        fontSize: 18,
        height: 26 / 18,
        fontWeight: FontWeight.w600,
        color: WbColors.textPrimary,
      );

  static TextStyle get subtitle => _base.copyWith(
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w500,
        color: WbColors.textPrimary,
      );

  static TextStyle get body => _base.copyWith(
        fontSize: 14,
        height: 22 / 14,
        fontWeight: FontWeight.w400,
        color: WbColors.textPrimary,
      );

  static TextStyle get caption => _base.copyWith(
        fontSize: 12,
        height: 18 / 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.15 / 100 * 12,
        color: WbColors.textSecondary,
      );

  static TextStyle get label => _base.copyWith(
        fontSize: 13,
        height: 18 / 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.25 / 100 * 13,
        color: WbColors.textPrimary,
      );

  // Not a named token in the spec, but used in the mockup for micro-labels (11px).
  static TextStyle get micro => _base.copyWith(
        fontSize: 11,
        height: 14 / 11,
        fontWeight: FontWeight.w400,
        color: WbColors.textSecondary,
      );
}
