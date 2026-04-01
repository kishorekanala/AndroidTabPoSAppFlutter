import 'package:flutter/material.dart';

/// POS brand palette – mirrors Android colors.xml
class PosColors {
  PosColors._();

  static const Color primary = Color(0xFF1B5E20);
  static const Color primaryDark = Color(0xFF0D3B13);
  static const Color accent = Color(0xFFFF6F00);

  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBg = Color(0xFFFAFAFA);

  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  static const Color divider = Color(0xFFBDBDBD);
  static const Color logBg = Color(0xFFECEFF1);

  static const Color btnCashGreen = Color(0xFF2E7D32);
  static const Color btnCardBlue = Color(0xFF1565C0);
  static const Color btnPrintTeal = Color(0xFF00695C);
  static const Color btnVoidOrange = Color(0xFFE65100);
  static const Color btnCancelRed = Color(0xFFC62828);
  static const Color btnNewTxnGrey = Color(0xFF455A64);

  static const Color cartHeaderBg = Color(0xFFE8F5E9);
  static const Color cartRowAlt = Color(0xFFF1F8E9);
}

/// POS dimension constants – mirrors Android dimens.xml (sw600dp tablet)
class PosDimens {
  PosDimens._();

  static const double padding = 24.0;
  static const double headerText = 30.0;
  static const double sectionTitle = 20.0;
  static const double bodyText = 18.0;
  static const double buttonText = 18.0;
  static const double inputText = 18.0;
  static const double logText = 14.0;
  static const double cartText = 16.0;
  static const double totalText = 24.0;
  static const double cardElevation = 6.0;
  static const double cardRadius = 16.0;
  static const double buttonHeight = 56.0;
}

/// Build the Material theme matching the Android POS style.
ThemeData posTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: PosColors.primary,
      primary: PosColors.primary,
      secondary: PosColors.accent,
      surface: PosColors.surface,
    ),
    scaffoldBackgroundColor: PosColors.background,
    cardTheme: CardThemeData(
      elevation: PosDimens.cardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(PosDimens.cardRadius),
      ),
      color: PosColors.surface,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: PosColors.primary,
      foregroundColor: PosColors.textOnPrimary,
    ),
  );
}
