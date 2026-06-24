import 'package:flutter/material.dart';
import '../../core/theme/color_tokens.dart';
import '../../core/theme/typography.dart';
import '../../core/theme/spacing.dart';
import '../../core/theme/radii.dart';

class VGSidebarItem {
  const VGSidebarItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isSelected = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isSelected;
}

class VGSidebar extends StatelessWidget {
  const VGSidebar({
    super.key,
    required this.items,
    this.bottomItem,
  });

  final List<VGSidebarItem> items;
  final VGSidebarItem? bottomItem;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      decoration: const BoxDecoration(
        color: VGColors.surface0,
        border: Border(
          right: BorderSide(color: VGColors.borderDefault, width: 1),
        ),
      ),
      child: Column(
        children: [
          // Header / Logo area
          Padding(
            padding: const EdgeInsets.all(VGSpacing.xl),
            child: Row(
              children: [
                Icon(Icons.bolt, color: VGColors.primary, size: 24),
                const SizedBox(width: VGSpacing.sm),
                Text(
                  'VOLTGUARD',
                  style: VGTypography.headingMd.copyWith(
                    letterSpacing: 2,
                    color: VGColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          
          const Divider(height: 1, color: VGColors.borderSubtle),
          const SizedBox(height: VGSpacing.md),
          
          // Main Navigation
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: VGSpacing.md),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return _SidebarItemWidget(item: items[index]);
              },
            ),
          ),

          // Bottom Navigation
          if (bottomItem != null) ...[
            const Divider(height: 1, color: VGColors.borderSubtle),
            Padding(
              padding: const EdgeInsets.all(VGSpacing.md),
              child: _SidebarItemWidget(item: bottomItem!),
            ),
          ],
        ],
      ),
    );
  }
}

class _SidebarItemWidget extends StatefulWidget {
  const _SidebarItemWidget({required this.item});
  final VGSidebarItem item;

  @override
  State<_SidebarItemWidget> createState() => _SidebarItemWidgetState();
}

class _SidebarItemWidgetState extends State<_SidebarItemWidget> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isSelected = widget.item.isSelected;
    final color = isSelected ? VGColors.primary : (_hovered ? VGColors.textPrimary : VGColors.textSecondary);
    final bgColor = isSelected ? VGColors.primaryMuted : (_hovered ? VGColors.surfaceHover : Colors.transparent);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.item.onTap,
        child: Container(
          margin: const EdgeInsets.only(bottom: VGSpacing.xs),
          padding: const EdgeInsets.symmetric(horizontal: VGSpacing.md, vertical: VGSpacing.md),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: VGRadii.button,
            border: Border.all(
              color: isSelected ? VGColors.primary.withValues(alpha: 0.2) : Colors.transparent,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Icon(widget.item.icon, size: 18, color: color),
              const SizedBox(width: VGSpacing.md),
              Text(
                widget.item.label,
                style: VGTypography.bodyMd.copyWith(
                  color: color,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
