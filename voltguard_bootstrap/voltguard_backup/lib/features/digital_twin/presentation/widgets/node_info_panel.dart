import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';

import '../../../../core/routing/route_paths.dart';
import '../../../../core/theme/color_tokens.dart';
import '../../../../core/theme/digital_twin_language.dart';
import '../../../../core/theme/electricity_flow_language.dart';
import '../../application/twin_topology.dart';

class NodeInfoPanel extends StatelessWidget {
  const NodeInfoPanel({
    super.key,
    required this.node,
    required this.state,
    required this.onClose,
  });

  final TwinNode node;
  final NodeRuntimeState state;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final visualSpec = ElectricityFlowLanguage.specFor(state.flowState);

    return Container(
      width: 300,
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: VGColors.surface1,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: VGColors.borderSubtle),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: VGColors.borderSubtle)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    node.label,
                    style: const TextStyle(
                      color: VGColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close, color: VGColors.textSecondary, size: 20),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: onClose,
                ),
              ],
            ),
          ),
          
          // Status Strip
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
            color: visualSpec.color.withValues(alpha: 0.1),
            child: Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: visualSpec.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  _formatFlowState(state.flowState),
                  style: TextStyle(
                    color: visualSpec.color,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // Metadata
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDataRow('Load Factor', '${(state.loadFactor * 100).toStringAsFixed(1)}%'),
                const SizedBox(height: 8),
                _buildDataRow('Anomaly Score', '${(state.anomalyScore * 100).toStringAsFixed(1)}%'),
                const Divider(color: VGColors.borderSubtle, height: 24),
                
                ...node.metadata.entries.map((e) => Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: _buildDataRow(e.key, e.value),
                )),
                
                if (node.type == TwinNodeType.house) ...[
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        context.push('\${RoutePaths.houseDetail}/\${node.id}');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: VGColors.primary,
                        foregroundColor: VGColors.textPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      icon: const Icon(Icons.analytics, size: 18),
                      label: const Text('View Intelligence'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDataRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 110,
          child: Text(
            label,
            style: const TextStyle(color: VGColors.textSecondary, fontSize: 13),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: VGColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  String _formatFlowState(FlowState state) {
    switch (state) {
      case FlowState.normal:
        return 'Normal';
      case FlowState.highConsumption:
        return 'High Consumption';
      case FlowState.suspicious:
        return 'Suspicious Activity';
      case FlowState.theft:
        return 'Confirmed Theft';
      case FlowState.offline:
        return 'Offline';
    }
  }
}
