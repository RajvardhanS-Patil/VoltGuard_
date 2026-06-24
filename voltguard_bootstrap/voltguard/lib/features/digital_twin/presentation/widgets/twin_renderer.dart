import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../../../core/theme/digital_twin_language.dart';
import '../../../../core/theme/electricity_flow_language.dart';
import '../../application/twin_topology.dart';
import 'twin_animation_engine.dart';

// ─────────────────────────────────────────────────────────────────────────────
// Digital Twin — CustomPainter Renderer
//
// The core rendering engine for the grid. Draws edges, glows, nodes, and
// labels in strict z-order. Optimized for 60fps by separating static path
// calculations from dynamic state painting where possible.
// ─────────────────────────────────────────────────────────────────────────────

class TwinRenderer extends CustomPainter {
  TwinRenderer({
    required this.topology,
    required this.nodeStates,
    required this.selectedNodeId,
    required this.animationEngine,
    required this.zoomScale,
  }) : super(repaint: animationEngine);

  final TwinTopology topology;
  final Map<String, NodeRuntimeState> nodeStates;
  final String? selectedNodeId;
  final TwinAnimationEngine animationEngine;
  final double zoomScale;

  @override
  void paint(Canvas canvas, Size size) {
    // 1. Draw grid background (optional, for spatial reference)
    _drawGridBackground(canvas, size);

    // 2. Draw edges (connections)
    _drawEdges(canvas);

    // 3. Draw node glows (behind nodes)
    _drawNodeGlows(canvas);

    // 4. Draw nodes (shapes)
    _drawNodes(canvas);

    // 5. Draw selection ring (if a node is selected)
    _drawSelectionRing(canvas);

    // 6. Draw labels (top-most, only if zoomed in enough)
    if (zoomScale >= DigitalTwinLanguage.zoomDetailThreshold) {
      _drawLabels(canvas);
    }
  }

  // ── Grid Background ────────────────────────────────────────────────────────

  void _drawGridBackground(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = DigitalTwinLanguage.gridPatternColor
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    final spacing = DigitalTwinLanguage.gridPatternSpacing;
    for (double x = 0; x <= size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  // ── Edges ──────────────────────────────────────────────────────────────────

  void _drawEdges(Canvas canvas) {
    for (final edge in topology.edges) {
      final source = topology.nodeMap[edge.sourceId];
      if (source == null) continue;

      final sourceState = nodeStates[source.id] ?? NodeRuntimeState.normal;
      
      // If this is a diversion edge (theft branch), ONLY draw it if the
      // source node is actually in a theft state.
      if (edge.isDiversion && sourceState.flowState != FlowState.theft) {
        continue;
      }

      final targetPos = edge.isDiversion 
          ? edge.diversionTarget! 
          : topology.nodeMap[edge.targetId]?.position;

      if (targetPos == null) continue;

      final flowSpec = ElectricityFlowLanguage.specFor(sourceState.flowState);
      
      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..color = flowSpec.color
        ..strokeWidth = ElectricityFlowLanguage.lineWidthForLoad(sourceState.loadFactor);

      final path = Path()
        ..moveTo(source.position.dx, source.position.dy)
        ..lineTo(targetPos.dx, targetPos.dy);

      // Apply dash pattern if needed
      if (flowSpec.dashPattern.isNotEmpty) {
        // Calculate offset based on animation engine and flow pulse speed
        final offset = animationEngine.dashOffset * flowSpec.pulseSpeed;
        _drawDashedPath(canvas, path, paint, flowSpec.dashPattern, offset);
      } else {
        canvas.drawPath(path, paint);
      }
    }
  }

  void _drawDashedPath(
    Canvas canvas, 
    Path path, 
    Paint paint, 
    List<double> dashArray, 
    double dashOffset,
  ) {
    // Simplified dashed path rendering for straight lines.
    // In a production app with curved paths, we'd use path_drawing's dashPath.
    final metrics = path.computeMetrics().toList();
    if (metrics.isEmpty) return;

    final metric = metrics.first;
    final length = metric.length;
    
    double distance = dashOffset % (dashArray[0] + dashArray[1]);
    bool draw = true;
    int dashIndex = 0;

    final dashedPath = Path();

    while (distance < length) {
      final step = dashArray[dashIndex % dashArray.length];
      if (draw) {
        final start = distance;
        final end = math.min(distance + step, length);
        dashedPath.addPath(metric.extractPath(start, end), Offset.zero);
      }
      distance += step;
      draw = !draw;
      dashIndex++;
    }

    canvas.drawPath(dashedPath, paint);
  }

  // ── Nodes & Glows ──────────────────────────────────────────────────────────

  void _drawNodeGlows(Canvas canvas) {
    for (final node in topology.nodes) {
      final state = nodeStates[node.id] ?? NodeRuntimeState.normal;
      final twinState = _determineTwinState(node.id, state);
      final glowRadius = DigitalTwinLanguage.nodeGlowRadius(twinState, state.anomalyScore);

      if (glowRadius <= 0) continue;

      // Apply breathing pulse to glow if it's anomalous
      final activeRadius = twinState == TwinNodeState.anomalous 
          ? glowRadius * (0.8 + 0.4 * animationEngine.pulsePhase)
          : glowRadius;

      final color = DigitalTwinLanguage.nodeStroke(twinState, state.flowState);
      
      final paint = Paint()
        ..color = color.withValues(alpha: 0.4)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, activeRadius);

      canvas.drawCircle(node.position, activeRadius, paint);
    }
  }

  void _drawNodes(Canvas canvas) {
    for (final node in topology.nodes) {
      final state = nodeStates[node.id] ?? NodeRuntimeState.normal;
      final twinState = _determineTwinState(node.id, state);
      final geom = DigitalTwinLanguage.nodeGeometry[node.type]!;
      
      final fillColor = DigitalTwinLanguage.nodeFill(twinState, state.flowState);
      var strokeColor = DigitalTwinLanguage.nodeStroke(twinState, state.flowState);
      
      // If theft, apply strobe effect to stroke
      if (state.flowState == FlowState.theft) {
         strokeColor = Color.lerp(strokeColor, VGColors.textInverse, animationEngine.strobePhase * 0.5)!;
      }

      final fillPaint = Paint()
        ..style = PaintingStyle.fill
        ..color = fillColor;

      final strokePaint = Paint()
        ..style = PaintingStyle.stroke
        ..color = strokeColor
        ..strokeWidth = twinState == TwinNodeState.selected 
            ? geom.selectedBorderWidth 
            : geom.borderWidth;

      // Apply opacity if offline
      if (twinState == TwinNodeState.offline) {
        fillPaint.color = fillPaint.color.withValues(alpha: fillPaint.color.a * 0.6);
        strokePaint.color = strokePaint.color.withValues(alpha: strokePaint.color.a * 0.6);
      }

      final rect = Rect.fromCenter(
        center: node.position, 
        width: geom.size, 
        height: geom.size,
      );

      switch (geom.shape) {
        case TwinNodeShape.hexagon:
          _drawHexagon(canvas, rect, fillPaint, strokePaint);
          break;
        case TwinNodeShape.circle:
          canvas.drawCircle(node.position, geom.size / 2, fillPaint);
          canvas.drawCircle(node.position, geom.size / 2, strokePaint);
          break;
        case TwinNodeShape.roundedSquare:
          final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(4));
          canvas.drawRRect(rrect, fillPaint);
          canvas.drawRRect(rrect, strokePaint);
          break;
        case TwinNodeShape.dashedRect:
          // Cluster shape, skipped for demo
          break;
      }
    }
  }

  void _drawHexagon(Canvas canvas, Rect rect, Paint fill, Paint stroke) {
    final path = Path();
    final center = rect.center;
    final size = rect.width / 2;
    for (int i = 0; i < 6; i++) {
      final angle = (math.pi / 3) * i + (math.pi / 6); // Pointy top
      final x = center.dx + size * math.cos(angle);
      final y = center.dy + size * math.sin(angle);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();
    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
  }

  // ── Selection Ring ─────────────────────────────────────────────────────────

  void _drawSelectionRing(Canvas canvas) {
    if (selectedNodeId == null) return;
    
    final node = topology.nodeMap[selectedNodeId!];
    if (node == null) return;

    final geom = DigitalTwinLanguage.nodeGeometry[node.type]!;
    final radius = (geom.size / 2) + DigitalTwinLanguage.selectionRingGap;

    // Pulse the selection ring slightly
    final pulseScale = 1.0 + (0.1 * animationEngine.pulsePhase);
    
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..color = DigitalTwinLanguage.selectionRingColor
      ..strokeWidth = DigitalTwinLanguage.selectionRingWidth;

    canvas.drawCircle(node.position, radius * pulseScale, paint);
  }

  // ── Labels ─────────────────────────────────────────────────────────────────

  void _drawLabels(Canvas canvas) {
    for (final node in topology.nodes) {
      final textSpan = TextSpan(
        text: node.label,
        style: TextStyle(
          color: DigitalTwinLanguage.labelText,
          fontSize: DigitalTwinLanguage.labelFontSize / zoomScale, // Counter-scale text so it stays readable
          fontWeight: FontWeight.w600,
          fontFamily: 'Roboto', 
        ),
      );
      
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
      )..layout();

      final geom = DigitalTwinLanguage.nodeGeometry[node.type]!;
      final offset = Offset(
        node.position.dx - (textPainter.width / 2),
        node.position.dy + (geom.size / 2) + (8 / zoomScale),
      );

      // Draw label background pill
      final bgRect = Rect.fromLTWH(
        offset.dx - 4, 
        offset.dy - 2, 
        textPainter.width + 8, 
        textPainter.height + 4,
      );
      
      final bgPaint = Paint()
        ..color = DigitalTwinLanguage.labelBackground
        ..style = PaintingStyle.fill;
        
      canvas.drawRRect(
        RRect.fromRectAndRadius(bgRect, Radius.circular(4 / zoomScale)), 
        bgPaint,
      );

      textPainter.paint(canvas, offset);
    }
  }

  // ── Helpers ────────────────────────────────────────────────────────────────

  TwinNodeState _determineTwinState(String nodeId, NodeRuntimeState state) {
    if (state.flowState == FlowState.offline) return TwinNodeState.offline;
    if (nodeId == selectedNodeId) return TwinNodeState.selected;
    if (state.anomalyScore > 0.1) return TwinNodeState.anomalous;
    if (state.flowState != FlowState.normal) return TwinNodeState.active;
    return TwinNodeState.idle;
  }

  @override
  bool shouldRepaint(covariant TwinRenderer oldDelegate) {
    return oldDelegate.selectedNodeId != selectedNodeId || 
           oldDelegate.zoomScale != zoomScale ||
           oldDelegate.nodeStates != nodeStates; 
           // We don't check animationEngine because it triggers repaint internally
  }
}
