import 'package:flutter/material.dart';
import '../../core/theme/color_tokens.dart';
import '../../core/theme/typography.dart';
import '../../core/theme/spacing.dart';

class VGSectionHeader extends StatelessWidget {
  const VGSectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.action,
  });

  final String title;
  final String? subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: VGSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: VGTypography.headingMd.copyWith(
                    color: VGColors.textPrimary,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style: VGTypography.bodyMd.copyWith(
                      color: VGColors.textSecondary,
                    ),
                  ),
                ]
              ],
            ),
          ),
          if (action != null) action!,
        ],
      ),
    );
  }
}
