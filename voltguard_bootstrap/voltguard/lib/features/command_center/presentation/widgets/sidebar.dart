import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/route_paths.dart';
import '../../../../core/theme/color_tokens.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/typography.dart';
import '../../../../shared/widgets/vg_badge.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Desktop Sidebar
//
// A fixed-width left navigation panel used in the Desktop Layout.
// Contains branding, primary navigation links, and system status indicators.
// ─────────────────────────────────────────────────────────────────────────────

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine current route for active states
    final location = GoRouterState.of(context).uri.path;

    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: VGColors.surface1,
        border: Border(
          right: BorderSide(
            color: VGColors.borderStrong.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ── Branding Header ────────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(VGSpacing.xl),
            child: Row(
              children: [
                Icon(Icons.bolt, color: VGColors.accent, size: 28),
                const SizedBox(width: VGSpacing.sm),
                Text(
                  'VOLTGUARD',
                  style: VGTypography.headingMd.copyWith(
                    letterSpacing: 2,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: VGSpacing.md),

          // ── Navigation Links ───────────────────────────────────────────────
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: VGSpacing.md),
              children: [
                _NavItem(
                  icon: Icons.dashboard_rounded,
                  label: 'Command Center',
                  isActive: location == RoutePaths.commandCenter,
                  onTap: () => context.go(RoutePaths.commandCenter),
                ),
                _NavItem(
                  icon: Icons.hub_rounded,
                  label: 'Digital Twin',
                  isActive: location == RoutePaths.digitalTwin,
                  onTap: () => context.go(RoutePaths.digitalTwin),
                ),
                _NavItem(
                  icon: Icons.warning_rounded,
                  label: 'Incident Center',
                  isActive: location == RoutePaths.incidentCenter,
                  onTap: () => context.go(RoutePaths.incidentCenter),
                  badgeCount: 3, // Mock active incidents
                ),
                _NavItem(
                  icon: Icons.analytics_rounded,
                  label: 'Revenue Analytics',
                  isActive: location == RoutePaths.revenueAnalytics,
                  onTap: () => context.go(RoutePaths.revenueAnalytics),
                ),
                _NavItem(
                  icon: Icons.psychology_rounded,
                  label: 'AUIF Hub',
                  isActive: location == RoutePaths.auifDashboard,
                  onTap: () => context.go(RoutePaths.auifDashboard),
                ),
              ],
            ),
          ),

          // ── System Status Footer ───────────────────────────────────────────
          const Divider(height: 1, color: VGColors.borderStrong),
          Padding(
            padding: const EdgeInsets.all(VGSpacing.lg),
            child: Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: VGColors.success,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: VGSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'System Online',
                        style: VGTypography.bodyMd.copyWith(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Edge telemetry synced',
                        style: VGTypography.caption.copyWith(color: VGColors.textTertiary),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    this.badgeCount,
  });

  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final int? badgeCount;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? VGColors.accent : VGColors.textSecondary;
    final bgColor = isActive ? VGColors.accent.withValues(alpha: 0.1) : Colors.transparent;

    return Container(
      margin: const EdgeInsets.only(bottom: VGSpacing.sm),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: color, size: 22),
        title: Text(
          label,
          style: VGTypography.bodyMd.copyWith(
            color: isActive ? VGColors.textPrimary : VGColors.textSecondary,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        trailing: badgeCount != null && badgeCount! > 0
            ? VGBadge(
                label: badgeCount.toString(),
                color: VGColors.danger,
              )
            : null,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        onTap: onTap,
        hoverColor: VGColors.surfaceHover.withValues(alpha: 0.05),
      ),
    );
  }
}
