import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:go_router/go_router.dart';

import '../../../core/routing/route_paths.dart';
import '../../../core/theme/color_tokens.dart';
import '../../../core/theme/theme_provider.dart';
import '../../../shared/widgets/mission_control_background.dart';
import '../../digital_twin/presentation/digital_twin_page.dart';
import 'widgets/dashboard_layout.dart';
import 'widgets/dashboard_panel.dart';

class CommandCenterPage extends ConsumerWidget {
  const CommandCenterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'VOLTGUARD COMMAND',
          style: TextStyle(
            color: VGColors.textSecondary,
            fontSize: 14,
            letterSpacing: 2.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isDark ? Icons.light_mode : Icons.dark_mode,
              color: VGColors.textPrimary,
            ),
            onPressed: () => ref.read(themeModeProvider.notifier).toggleTheme(),
            tooltip: 'Toggle Theme',
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Stack(
        children: [
          const MissionControlBackground(),
          DashboardLayout(
            centerContent: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200, maxHeight: 900),
                child: const AspectRatio(
                  aspectRatio: 4 / 3, // Maintains the digital twin grid proportion
                  child: DigitalTwinPage(),
                ),
              ),
            ),
            rightPanel: const DashboardPanel(),
          ),
        ],
      ),
      floatingActionButton: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 700;
          if (isMobile) {
            return FloatingActionButton.extended(
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  backgroundColor: VGColors.canvas,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
                  ),
                  builder: (context) => DraggableScrollableSheet(
                    initialChildSize: 0.8,
                    maxChildSize: 0.95,
                    minChildSize: 0.4,
                    expand: false,
                    builder: (context, scrollController) {
                      return DashboardPanel(scrollController: scrollController);
                    },
                  ),
                );
              },
              backgroundColor: VGColors.primary,
              icon: const Icon(Icons.analytics, color: Colors.white),
              label: const Text('Intelligence', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            );
          } else {
            return FloatingActionButton.extended(
              onPressed: () => context.push(RoutePaths.auifDashboard),
              backgroundColor: VGColors.accent,
              icon: const Icon(Icons.memory, color: Colors.white),
              label: const Text('AUIF Hub', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            );
          }
        },
      ),
    );
  }
}
