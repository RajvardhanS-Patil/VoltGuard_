import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/digital_twin_language.dart';
import '../../application/twin_topology.dart';
import 'topology_painter.dart';

class TopologyCanvas extends StatefulWidget {
  const TopologyCanvas({
    super.key,
    required this.topology,
    required this.states,
    required this.selectedNodeId,
    required this.onNodeSelected,
  });

  final TwinTopology topology;
  final Map<String, NodeRuntimeState> states;
  final String? selectedNodeId;
  final ValueChanged<String?> onNodeSelected;

  @override
  State<TopologyCanvas> createState() => _TopologyCanvasState();
}

class _TopologyCanvasState extends State<TopologyCanvas> with TickerProviderStateMixin {
  late AnimationController _flowController;
  late AnimationController _transitionController;
  final TransformationController _transformationController = TransformationController();
  
  String? _hoveredNodeId;
  Map<String, NodeRuntimeState> _previousStates = {};

  @override
  void initState() {
    super.initState();
    _previousStates = widget.states;
    
    // Continuous flow animation
    _flowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    // State transition animation
    _transitionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _transitionController.value = 1.0;
  }

  @override
  void didUpdateWidget(TopologyCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.states != oldWidget.states) {
      _previousStates = oldWidget.states;
      _transitionController.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _flowController.dispose();
    _transitionController.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  String? _getNodeIdAtPosition(Offset globalPosition) {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final Offset localPosition = renderBox.globalToLocal(globalPosition);
    final Matrix4 inverseMatrix = Matrix4.inverted(_transformationController.value);
    final Offset scenePosition = MatrixUtils.transformPoint(inverseMatrix, localPosition);

    const double hitRadius = 30.0;
    String? nearestNodeId;
    double minDistance = double.infinity;

    for (final node in widget.topology.nodes) {
      final distance = (node.position - scenePosition).distance;
      if (distance < hitRadius && distance < minDistance) {
        minDistance = distance;
        nearestNodeId = node.id;
      }
    }
    return nearestNodeId;
  }

  void _handleTap(TapUpDetails details) {
    final nodeId = _getNodeIdAtPosition(details.globalPosition);
    if (nodeId != widget.selectedNodeId) {
      widget.onNodeSelected(nodeId);
    }
  }

  void _handleHover(PointerEvent details) {
    final nodeId = _getNodeIdAtPosition(details.position);
    if (details.kind == PointerDeviceKind.mouse) {
      // For mouse, we handle pan via secondary button or modifier keys
      // so we let InteractiveViewer handle the primary button (drag to pan).
    }
    if (nodeId != _hoveredNodeId) {
      setState(() {
        _hoveredNodeId = nodeId;
      });
    }
  }

  void _handleDoubleTap() {
    final double targetScale = (_transformationController.value.getMaxScaleOnAxis() < DigitalTwinLanguage.zoomMax - 0.5)
        ? _transformationController.value.getMaxScaleOnAxis() + 0.5
        : DigitalTwinLanguage.zoomMin;
    
    _transformationController.value = Matrix4.identity()
      ..translate(_transformationController.value.getTranslation().x, _transformationController.value.getTranslation().y)
      ..scale(targetScale, targetScale);
  }

  @override
  Widget build(BuildContext context) {
    final bounds = widget.topology.bounds;
    
    return Container(
      color: DigitalTwinLanguage.canvasBackground,
      child: MouseRegion(
        onHover: _handleHover,
        onExit: (_) {
          if (_hoveredNodeId != null) {
            setState(() => _hoveredNodeId = null);
          }
        },
        child: GestureDetector(
          onTapUp: _handleTap,
          onDoubleTap: _handleDoubleTap,
          child: InteractiveViewer(
            transformationController: _transformationController,
            minScale: DigitalTwinLanguage.zoomMin,
            maxScale: DigitalTwinLanguage.zoomMax,
            constrained: false,
            boundaryMargin: const EdgeInsets.all(500),
            child: SizedBox(
              width: bounds.width > 2000 ? bounds.width : 2000,
              height: bounds.height > 1500 ? bounds.height : 1500,
              child: AnimatedBuilder(
                animation: Listenable.merge([_flowController, _transitionController]),
                builder: (context, child) {
                  return CustomPaint(
                    painter: TwinTopologyPainter(
                      topology: widget.topology,
                      states: widget.states,
                      previousStates: _previousStates,
                      transitionProgress: _transitionController.value,
                      selectedNodeId: widget.selectedNodeId,
                      hoveredNodeId: _hoveredNodeId,
                      animationTick: _flowController.value,
                      isMobile: MediaQuery.of(context).size.width < 900,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
