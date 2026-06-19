import 'package:flutter/material.dart';
import 'color_tokens.dart';

/// Semantic colors for the Digital Twin / Incident Replay flow-state model.
/// Consumed via `Theme.of(context).extension<FlowStateColors>()!`.
class FlowStateColors extends ThemeExtension<FlowStateColors> {
  const FlowStateColors({
    required this.normal,
    required this.highConsumption,
    required this.suspicious,
    required this.theft,
    required this.offline,
  });

  final Color normal;
  final Color highConsumption;
  final Color suspicious;
  final Color theft;
  final Color offline;

  static const light = FlowStateColors(
    normal: ColorTokens.flowNormalLight,
    highConsumption: ColorTokens.flowHighConsumptionLight,
    suspicious: ColorTokens.flowSuspiciousLight,
    theft: ColorTokens.flowTheftLight,
    offline: ColorTokens.flowOfflineLight,
  );

  static const dark = FlowStateColors(
    normal: ColorTokens.flowNormalDark,
    highConsumption: ColorTokens.flowHighConsumptionDark,
    suspicious: ColorTokens.flowSuspiciousDark,
    theft: ColorTokens.flowTheftDark,
    offline: ColorTokens.flowOfflineDark,
  );

  @override
  FlowStateColors copyWith({
    Color? normal,
    Color? highConsumption,
    Color? suspicious,
    Color? theft,
    Color? offline,
  }) {
    return FlowStateColors(
      normal: normal ?? this.normal,
      highConsumption: highConsumption ?? this.highConsumption,
      suspicious: suspicious ?? this.suspicious,
      theft: theft ?? this.theft,
      offline: offline ?? this.offline,
    );
  }

  @override
  FlowStateColors lerp(ThemeExtension<FlowStateColors>? other, double t) {
    if (other is! FlowStateColors) return this;
    return FlowStateColors(
      normal: Color.lerp(normal, other.normal, t)!,
      highConsumption: Color.lerp(highConsumption, other.highConsumption, t)!,
      suspicious: Color.lerp(suspicious, other.suspicious, t)!,
      theft: Color.lerp(theft, other.theft, t)!,
      offline: Color.lerp(offline, other.offline, t)!,
    );
  }
}

/// Semantic colors for risk-tier bands (House Detail trend shading,
/// Dashboard health gauge, etc.).
class RiskTierColors extends ThemeExtension<RiskTierColors> {
  const RiskTierColors({
    required this.low,
    required this.medium,
    required this.high,
    required this.critical,
  });

  final Color low;
  final Color medium;
  final Color high;
  final Color critical;

  static const standard = RiskTierColors(
    low: ColorTokens.riskLow,
    medium: ColorTokens.riskMedium,
    high: ColorTokens.riskHigh,
    critical: ColorTokens.riskCritical,
  );

  @override
  RiskTierColors copyWith({
    Color? low,
    Color? medium,
    Color? high,
    Color? critical,
  }) {
    return RiskTierColors(
      low: low ?? this.low,
      medium: medium ?? this.medium,
      high: high ?? this.high,
      critical: critical ?? this.critical,
    );
  }

  @override
  RiskTierColors lerp(ThemeExtension<RiskTierColors>? other, double t) {
    if (other is! RiskTierColors) return this;
    return RiskTierColors(
      low: Color.lerp(low, other.low, t)!,
      medium: Color.lerp(medium, other.medium, t)!,
      high: Color.lerp(high, other.high, t)!,
      critical: Color.lerp(critical, other.critical, t)!,
    );
  }
}
