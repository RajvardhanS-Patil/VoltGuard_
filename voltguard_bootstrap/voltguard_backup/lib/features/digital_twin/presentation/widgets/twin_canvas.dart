import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vector_math/vector_math_64.dart' show Vector3;

import '../../../../core/theme/digital_twin_language.dart';
import '../../application/twin_providers.dart';
import 'twin_animation_engine.dart';
import 'twin_renderer.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Digital Twin — Interactive Canvas
//
// Wraps the [TwinRenderer] in an [InteractiveViewer] to handle pan & zoom.
// Also handles hit-testing (tap detection) to select nodes, communicating
// selections back to the Riverpod state.
// ─────────────────────────────────────────────────────────────────────────────

class TwinCanvas extends ConsumerStatefulWidget {
  const TwinCanvas({super.key});

  @override
  ConsumerState<TwinCanvas> createState() => _TwinCanvasState();
}

class _TwinCanvasState extends ConsumerState<TwinCanvas> with SingleTickerProviderStateMixin {
  late final TwinAnimationEngine _animationEngine;
  final TransformationController _transformController = TransformationController();
  
  double _currentZoom = DigitalTwinLanguage.zoomDefault;

  @override
  void initState() {
    super.initState();
    _animationEngine = TwinAnimationEngine(this);
    
    _transformController.addListener(() {
      final zoom = _transformController.value.getMaxScaleOnAxis();
      if ((zoom - _currentZoom).abs() > 0.05) {
        setState(() => _currentZoom = zoom);
      }
    });

    // Post-frame to center the topology
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _centerTopology();
    });
  }

  @override
  void dispose() {
    _animationEngine.dispose();
    _transformController.dispose();
    super.dispose();
  }

  void _centerTopology() {
    final topology = ref.read(twinTopologyProvider);
    final bounds = topology.bounds;
    
    // For demo, we just translate to a reasonable starting view
    // In production, we'd calculate the exact matrix to fit `bounds`
    // within the current viewport size.
    _transformController.value = Matrix4.identity()
      ..translate(20.0, 50.0) // Shift right and down slightly
      ..scale(DigitalTwinLanguage.zoomDefault, DigitalTwinLanguage.zoomDefault);
  }

  void _handleTap(TapUpDetails details) {
    final topology = ref.read(twinTopologyProvider);
    
    // Transform the screen tap location into canvas coordinates
    final renderBox = context.findRenderObject() as RenderBox;
    final localPosition = renderBox.globalToLocal(details.globalPosition);
    
    // Apply inverse transform matrix to get logical coordinates
    final matrix = _transformController.value.clone();
    matrix.invert();
    final vector = matrix.transform3(
      Vector3(localPosition.dx, localPosition.dy, 0),
    );
    final logicalTap = Offset(vector.x, vector.y);

    // Hit-test nodes
    String? hitNodeId;
    for (final node in topology.nodes) {
      final geom = DigitalTwinLanguage.nodeGeometry[node.type]!;
      // Simple circle hit-test (generous hit area)
      final hitRadius = (geom.size / 2) + 12.0; 
      
      final distance = (node.position - logicalTap).distance;
      if (distance <= hitRadius) {
        hitNodeId = node.id;
        break; // Node found
      }
    }

    // Update selection in Riverpod
    ref.read(twinSelectedNodeProvider.notifier).state = hitNodeId;
  }

  void _handleDoubleTap() {
    // Zoom in on double tap
    final double targetScale = (_currentZoom < DigitalTwinLanguage.zoomMax - 0.5)
        ? _currentZoom + 0.5
        : DigitalTwinLanguage.zoomMin;
    
    _transformController.value = Matrix4.identity()
      ..translate(_transformController.value.getTranslation().x, _transformController.value.getTranslation().y)
      ..scale(targetScale, targetScale);
  }

  @override
  Widget build(BuildContext context) {
    final topology = ref.watch(twinTopologyProvider);
    final nodeStates = ref.watch(twinNodeStatesProvider);
    final selectedNodeId = ref.watch(twinSelectedNodeProvider);
    
    // Determine if we are on a mobile viewport
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
      color: DigitalTwinLanguage.canvasBackground,
      child: GestureDetector(
        onTapUp: _handleTap,
        onDoubleTap: _handleDoubleTap,
        child: InteractiveViewer(
          transformationController: _transformController,
          minScale: DigitalTwinLanguage.zoomMin,
          maxScale: DigitalTwinLanguage.zoomMax,
          constrained: false, // Allows panning outside the bounds
          boundaryMargin: const EdgeInsets.all(2000), // Infinite canvas feel
          child: SizedBox(
            // We give it a large fixed size so panning works smoothly
            width: 3000,
            height: 3000,
            child: RepaintBoundary(
              child: CustomPaint(
                painter: TwinRenderer(
                  topology: topology,
                  nodeStates: nodeStates,
                  selectedNodeId: selectedNodeId,
                  animationEngine: _animationEngine,
                  zoomScale: _currentZoom,
                ),
                willChange: true,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
