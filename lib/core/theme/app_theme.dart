import 'package:flutter/material.dart';
import 'color_tokens.dart';
import 'theme_extensions.dart';
import 'typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    // Note: `surface` is intentionally NOT passed to fromSeed() here — it's
    // unreliably honored by the tonal-palette generator across Flutter
    // versions (flutter/flutter#150074). We set the literal token directly
    // on scaffoldBackgroundColor instead, so it always wins.
    final scheme = ColorScheme.fromSeed(
      seedColor: ColorTokens.brandSeed,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: ColorTokens.surfaceLight,
      textTheme: AppTypography.textTheme(scheme),
      extensions: const [
        FlowStateColors.light,
        RiskTierColors.standard,
      ],
    );
  }

  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: ColorTokens.brandSeed,
      brightness: Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: ColorTokens.surfaceDark,
      textTheme: AppTypography.textTheme(scheme),
      extensions: const [
        FlowStateColors.dark,
        RiskTierColors.standard,
      ],
    );
  }
}

/// Convenience accessors so feature code reads
/// `context.flowStateColors.theft` instead of the verbose
/// `Theme.of(context).extension<FlowStateColors>()!` everywhere.
extension ThemeContextX on BuildContext {
  FlowStateColors get flowStateColors =>
      Theme.of(this).extension<FlowStateColors>()!;

  RiskTierColors get riskTierColors =>
      Theme.of(this).extension<RiskTierColors>()!;
}
