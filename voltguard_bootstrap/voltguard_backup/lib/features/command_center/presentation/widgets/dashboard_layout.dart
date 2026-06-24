import 'package:flutter/material.dart';
import '../../../../core/theme/color_tokens.dart';
import 'sidebar.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Dashboard Layout Shell
//
// A responsive root shell that orchestrates the 3-column layout on Desktop,
// 2-column layout on Tablet, and 1-column layout on Mobile.
// ─────────────────────────────────────────────────────────────────────────────

class DashboardLayout extends StatelessWidget {
  const DashboardLayout({
    super.key,
    required this.centerContent,
    this.rightPanel,
  });

  /// The primary view (e.g. Digital Twin, Analytics Grid).
  final Widget centerContent;

  /// The secondary view (e.g. Telemetry/Alerts panel).
  /// Optional on smaller screens, can be launched via a bottom sheet if needed.
  final Widget? rightPanel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VGColors.canvas,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;

          if (width > 1200) {
            // ── Desktop: 3-Column Layout ────────────────────────────────────
            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Sidebar(),
                Expanded(
                  flex: 7,
                  child: centerContent,
                ),
                if (rightPanel != null) ...[
                  Container(
                    width: 1,
                    color: VGColors.borderStrong.withValues(alpha: 0.2),
                  ),
                  SizedBox(
                    width: 380, // Fixed width for right panel on desktop
                    child: rightPanel!,
                  ),
                ],
              ],
            );
          } else if (width > 700) {
            // ── Tablet: 2-Column Layout ─────────────────────────────────────
            return Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Sidebar(),
                Expanded(
                  child: rightPanel == null
                      ? centerContent
                      : Column(
                          children: [
                            Expanded(flex: 3, child: centerContent),
                            const Divider(height: 1),
                            Expanded(flex: 2, child: rightPanel!),
                          ],
                        ),
                ),
              ],
            );
          } else {
            // ── Mobile: 1-Column Layout ─────────────────────────────────────
            // On mobile, we use a drawer for the sidebar instead of a fixed row.
            return Scaffold(
              appBar: AppBar(
                title: const Text('VoltGuard'),
                backgroundColor: VGColors.surface1,
              ),
              drawer: const Drawer(child: Sidebar()),
              body: centerContent,
              // Note: The floating action button to show rightPanel on mobile 
              // should ideally be passed in or handled inside the screen using this layout.
            );
          }
        },
      ),
    );
  }
}
