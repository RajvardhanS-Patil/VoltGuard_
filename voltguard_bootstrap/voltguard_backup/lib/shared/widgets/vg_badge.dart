import 'package:flutter/material.dart';

import '../../core/theme/color_tokens.dart';
import '../../core/theme/electricity_flow_language.dart';
import '../../core/theme/motion.dart';
import '../../core/theme/radii.dart';
import '../../core/theme/typography.dart';

// ─────────────────────────────────────────────────────────────────────────────
// VoltGuard Design System — Badge Components
//
// Three badge types:
//   1. Flow State Badge — color-coded pill showing a flow state
//   2. Risk Tier Badge  — severity level indicator
//   3. Status Badge     — generic labeled badge with semantic color
//
// Badges are always compact (micro typography), always pill-shaped, and
// optionally include a leading dot indicator for extra clarity in dense
// tables.
// ─────────────────────────────────────────────────────────────────────────────

/// A pill-shaped badge showing a flow state with semantic coloring.
class VGFlowBadge extends StatelessWidget {
  const VGFlowBadge({
    super.key,
    required this.state,
    this.showDot = true,
    this.compact = false,
  });

  final FlowState state;
  final bool showDot;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final spec = ElectricityFlowLanguage.specFor(state);
    return _BadgeShell(
      color: spec.color,
      label: _flowLabel(state),
      showDot: showDot,
      compact: compact,
    );
  }

  String _flowLabel(FlowState s) {
    switch (s) {
      case FlowState.normal:
        return 'Normal';
      case FlowState.highConsumption:
        return 'High';
      case FlowState.suspicious:
        return 'Suspicious';
      case FlowState.theft:
        return 'Theft';
      case FlowState.offline:
        return 'Offline';
    }
  }
}

// ── Risk Tier Badge ──────────────────────────────────────────────────────────

enum RiskTier { low, medium, high, critical }

class VGRiskBadge extends StatelessWidget {
  const VGRiskBadge({
    super.key,
    required this.tier,
    this.showDot = true,
    this.compact = false,
  });

  final RiskTier tier;
  final bool showDot;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return _BadgeShell(
      color: _tierColor(tier),
      label: _tierLabel(tier),
      showDot: showDot,
      compact: compact,
    );
  }

  Color _tierColor(RiskTier t) {
    switch (t) {
      case RiskTier.low:
        return VGColors.riskLow;
      case RiskTier.medium:
        return VGColors.riskMedium;
      case RiskTier.high:
        return VGColors.riskHigh;
      case RiskTier.critical:
        return VGColors.riskCritical;
    }
  }

  String _tierLabel(RiskTier t) {
    switch (t) {
      case RiskTier.low:
        return 'Low';
      case RiskTier.medium:
        return 'Medium';
      case RiskTier.high:
        return 'High';
      case RiskTier.critical:
        return 'Critical';
    }
  }
}

// ── Generic Status Badge ─────────────────────────────────────────────────────

class VGBadge extends StatelessWidget {
  const VGBadge({
    super.key,
    required this.label,
    required this.color,
    this.showDot = false,
    this.compact = false,
    this.icon,
  });

  final String label;
  final Color color;
  final bool showDot;
  final bool compact;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return _BadgeShell(
      color: color,
      label: label,
      showDot: showDot,
      compact: compact,
      icon: icon,
    );
  }
}

// ── Count Badge (notification counts, unread markers) ────────────────────────

class VGCountBadge extends StatelessWidget {
  const VGCountBadge({
    super.key,
    required this.count,
    this.color,
    this.maxCount = 99,
  });

  final int count;
  final Color? color;
  final int maxCount;

  @override
  Widget build(BuildContext context) {
    if (count <= 0) return const SizedBox.shrink();

    final displayCount = count > maxCount ? '$maxCount+' : '$count';
    final badgeColor = color ?? VGColors.danger;

    return Container(
      constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: badgeColor,
        borderRadius: VGRadii.fullRadius,
      ),
      alignment: Alignment.center,
      child: Text(
        displayCount,
        style: VGTypography.micro.copyWith(
          color: VGColors.textInverse,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════════
// Internal: shared badge shell
// ═══════════════════════════════════════════════════════════════════════════════

class _BadgeShell extends StatelessWidget {
  const _BadgeShell({
    required this.color,
    required this.label,
    this.showDot = false,
    this.compact = false,
    this.icon,
  });

  final Color color;
  final String label;
  final bool showDot;
  final bool compact;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final vertPad = compact ? 2.0 : 4.0;
    final horizPad = compact ? 6.0 : 10.0;
    final textStyle = compact ? VGTypography.micro : VGTypography.caption;

    return AnimatedContainer(
      duration: VGMotion.fast,
      padding: EdgeInsets.symmetric(horizontal: horizPad, vertical: vertPad),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: VGRadii.fullRadius,
        border: Border.all(
          color: color.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: compact ? 5 : 6,
              height: compact ? 5 : 6,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: compact ? 4 : 6),
          ],
          if (icon != null) ...[
            Icon(icon, size: compact ? 10 : 12, color: color),
            SizedBox(width: compact ? 3 : 4),
          ],
          Text(
            label,
            style: textStyle.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
