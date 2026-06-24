import 'dart:math' as math;
import 'package:flutter/material.dart';

import '../../../../core/theme/digital_twin_language.dart';
import '../../../../core/theme/electricity_flow_language.dart';
import '../../application/twin_topology.dart';

class TwinTopologyPainter extends CustomPainter {
  TwinTopologyPainter({
    required this.topology,
    required this.states,
    required this.previousStates,
    required this.transitionProgress,
    required this.selectedNodeId,
    required this.hoveredNodeId,
    required this.animationTick,
    this.isMobile = false,
  });

  final TwinTopology topology;
  final Map<String, NodeRuntimeState> states;
  final Map<String, NodeRuntimeState> previousStates;
  final double transitionProgress;
  final String? selectedNodeId;
  final String? hoveredNodeId;
  final double animationTick; // 0.0 to 1.0
  final bool isMobile;

  // Helper to lerp double values
  double _lerpDouble(double a, double b, double t) {
    return a + (b - a) * t;
  }

  // Gets the lerped visual spec and load factor for smooth transitions
  _LerpedState _getLerpedState(String nodeId) {
    final currentState = states[nodeId] ?? NodeRuntimeState.normal;
    final prevState = previousStates[nodeId] ?? NodeRuntimeState.normal;
    
    final currentSpec = ElectricityFlowLanguage.specFor(currentState.flowState);
    final prevSpec = ElectricityFlowLanguage.specFor(prevState.flowState);
    
    final lerpedColor = Color.lerp(prevSpec.color, currentSpec.color, transitionProgress) ?? currentSpec.color;
    final lerpedLoad = _lerpDouble(prevState.loadFactor, currentState.loadFactor, transitionProgress);
    final lerpedAnomaly = _lerpDouble(prevState.anomalyScore, currentState.anomalyScore, transitionProgress);
    final lerpedSpeed = _lerpDouble(prevSpec.pulseSpeed, currentSpec.pulseSpeed, transitionProgress);

    return _LerpedState(
      currentFlowState: currentState.flowState,
      color: lerpedColor,
      loadFactor: lerpedLoad,
      anomalyScore: lerpedAnomaly,
      pulseSpeed: lerpedSpeed,
      isOffline: currentState.flowState == FlowState.offline,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    _drawGrid(canvas, size);

    for (final edge in topology.edges) {
      _drawEdge(canvas, edge);
    }

    for (final node in topology.nodes) {
      _drawNode(canvas, node);
    }

    if (selectedNodeId != null) {
      final selectedNode = topology.nodeMap[selectedNodeId];
      if (selectedNode != null) {
        _drawSelectionRing(canvas, selectedNode);
      }
    }
    
    for (final node in topology.nodes) {
      _drawLabel(canvas, node);
    }
  }

  void _drawGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = DigitalTwinLanguage.gridPatternColor
      ..strokeWidth = 1;

    for (double x = 0; x <= size.width; x += DigitalTwinLanguage.gridPatternSpacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y <= size.height; y += DigitalTwinLanguage.gridPatternSpacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  void _drawEdge(Canvas canvas, TwinEdge edge) {
    final source = topology.nodeMap[edge.sourceId];
    if (source == null) return;
    
    final sourceState = _getLerpedState(source.id);

    if (edge.isDiversion && sourceState.currentFlowState != FlowState.theft) {
      // Transitioning out of theft: fade the diversion edge out
      if (transitionProgress == 1.0) return;
    }

    final targetPos = edge.isDiversion ? edge.diversionTarget! : topology.nodeMap[edge.targetId]?.position;
    if (targetPos == null) return;

    final isIdle = sourceState.currentFlowState == FlowState.normal && sourceState.loadFactor < 0.1;

    // Draw base track (dimmer version of the line)
    final trackOpacity = edge.isDiversion ? (1.0 - transitionProgress) * 0.3 : (isIdle ? 1.0 : 0.3);
    final trackColor = isIdle ? DigitalTwinLanguage.edgeIdle : sourceState.color.withValues(alpha: trackOpacity);
    final lineWidth = DigitalTwinLanguage.edgeWidthActive(sourceState.loadFactor);
    
    final trackPaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = trackColor
      ..strokeWidth = lineWidth;

    if (edge.isDiversion && sourceState.currentFlowState != FlowState.theft) {
       // Fading out
       trackPaint.color = trackColor.withValues(alpha: 1.0 - transitionProgress);
    } else if (edge.isDiversion && transitionProgress < 1.0) {
       // Fading in
       trackPaint.color = trackColor.withValues(alpha: transitionProgress);
    }

    canvas.drawLine(source.position, targetPos, trackPaint);

    // Draw Flowing Particles if not offline/idle
    if (!isIdle && !sourceState.isOffline && sourceState.pulseSpeed > 0) {
      _drawParticles(canvas, source.position, targetPos, sourceState, edge.isDiversion);
    }
  }

  void _drawParticles(Canvas canvas, Offset p1, Offset p2, _LerpedState state, bool isDiversion) {
    final distance = (p2 - p1).distance;
    final direction = (p2 - p1) / distance;
    
    // Spacing between particles - increase spacing on mobile to reduce count
    final double particleSpacing = isMobile ? 50.0 : 30.0;
    final double phaseOffset = (animationTick * state.pulseSpeed * particleSpacing * 5) % particleSpacing;
    
    double currentDistance = phaseOffset - particleSpacing;
    
    final particleRadius = math.max(2.0, DigitalTwinLanguage.edgeWidthActive(state.loadFactor) * 1.5);

    // Opacity for fading in/out if it's a diversion branch
    double branchOpacity = 1.0;
    if (isDiversion) {
      branchOpacity = state.currentFlowState == FlowState.theft ? transitionProgress : (1.0 - transitionProgress);
    }

    if (branchOpacity <= 0) return;

    final particlePaint = Paint()
      ..style = PaintingStyle.fill
      ..color = state.color.withValues(alpha: branchOpacity);
      
    final glowPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = state.color.withValues(alpha: branchOpacity * 0.8)
      ..maskFilter = MaskFilter.blur(BlurStyle.outer, isMobile ? particleRadius * 1.5 : particleRadius * 3);

    while (currentDistance < distance) {
      if (currentDistance > 0) {
        Offset pos = p1 + direction * currentDistance;
        
        // For theft diversion, make particles scatter as they reach the end
        if (isDiversion && currentDistance > distance * 0.7) {
          final scatterFactor = (currentDistance - distance * 0.7) / (distance * 0.3);
          final scatterX = math.sin(currentDistance * 0.5 + animationTick * 10) * 15 * scatterFactor;
          final scatterY = math.cos(currentDistance * 0.7 + animationTick * 10) * 15 * scatterFactor;
          pos += Offset(scatterX, scatterY);
          
          final fadeOut = 1.0 - scatterFactor;
          particlePaint.color = state.color.withValues(alpha: branchOpacity * fadeOut);
          glowPaint.color = state.color.withValues(alpha: branchOpacity * fadeOut * 0.6);
        }

        canvas.drawCircle(pos, particleRadius, glowPaint);
        canvas.drawCircle(pos, particleRadius * 0.6, particlePaint);
      }
      currentDistance += particleSpacing;
    }
  }

  void _drawNode(Canvas canvas, TwinNode node) {
    final state = _getLerpedState(node.id);
    final isSelected = node.id == selectedNodeId;
    final isHovered = node.id == hoveredNodeId;
    
    TwinNodeState visualState = TwinNodeState.idle;
    if (state.isOffline) {
      visualState = TwinNodeState.offline;
    } else if (isSelected) {
      visualState = TwinNodeState.selected;
    } else if (state.currentFlowState == FlowState.suspicious || state.currentFlowState == FlowState.theft) {
      visualState = TwinNodeState.anomalous;
    } else if (state.currentFlowState == FlowState.highConsumption) {
      visualState = TwinNodeState.active;
    } else if (isHovered) {
      visualState = TwinNodeState.hovered;
    }

    final geom = DigitalTwinLanguage.nodeGeometry[node.type]!;
    
    // Lerp base glow radius
    final currentGlowRadius = DigitalTwinLanguage.nodeGlowRadius(visualState, state.anomalyScore);
    
    // Alert pulses based on flow state and anomaly
    double dynamicGlowRadius = currentGlowRadius;
    double glowOpacity = 1.0;
    
    if (visualState == TwinNodeState.anomalous) {
      // Rapid flashing for theft, slower pulse for suspicious
      final pulse = math.sin(animationTick * math.pi * 2 * state.pulseSpeed); // -1 to 1
      dynamicGlowRadius = currentGlowRadius * (1.2 + 0.8 * pulse);
      if (state.currentFlowState == FlowState.theft) {
        glowOpacity = 0.6 + 0.4 * ((pulse + 1) / 2); // Flash brightness
      }
    } else if (visualState == TwinNodeState.active) {
      // Gentle pulse for high consumption
      final pulse = math.sin(animationTick * math.pi * 2 * state.pulseSpeed * 0.5);
      dynamicGlowRadius = currentGlowRadius * (0.8 + 0.2 * pulse);
    }

    // Draw Enhanced Electric Glow
    if (dynamicGlowRadius > 0) {
      final adjustedGlowRadius = isMobile ? dynamicGlowRadius * 0.5 : dynamicGlowRadius;
      final glowPaint = Paint()
        ..color = state.color.withValues(alpha: glowOpacity)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, adjustedGlowRadius);
      canvas.drawCircle(node.position, geom.size / 2, glowPaint);
      
      // Inner intensive core for anomalous states
      if (visualState == TwinNodeState.anomalous) {
        final coreGlowPaint = Paint()
          ..color = Colors.white.withValues(alpha: glowOpacity * 0.5)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, adjustedGlowRadius * 0.3);
        canvas.drawCircle(node.position, geom.size / 3, coreGlowPaint);
      }
    }

    // Node Fill and Stroke with smooth color transition
    final targetFillColor = DigitalTwinLanguage.nodeFill(visualState, state.currentFlowState);
    final targetStrokeColor = DigitalTwinLanguage.nodeStroke(visualState, state.currentFlowState);
    
    // We mix in the lerped state color if active/anomalous for smooth transition
    Color finalFill = targetFillColor;
    Color finalStroke = targetStrokeColor;
    
    if (visualState == TwinNodeState.active || visualState == TwinNodeState.anomalous) {
      finalFill = state.color.withValues(alpha: visualState == TwinNodeState.anomalous ? 0.25 : 0.15);
      finalStroke = state.color;
    }

    final fillPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = finalFill;
      
    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = finalStroke
      ..strokeWidth = isSelected ? geom.selectedBorderWidth : (isHovered ? geom.borderWidth * 1.5 : geom.borderWidth);

    if (geom.shape == TwinNodeShape.hexagon) {
      _drawHexagon(canvas, node.position, geom.size, fillPaint, strokePaint);
    } else if (geom.shape == TwinNodeShape.roundedSquare) {
      final rect = Rect.fromCenter(center: node.position, width: geom.size, height: geom.size);
      final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(4));
      canvas.drawRRect(rrect, fillPaint);
      canvas.drawRRect(rrect, strokePaint);
    } else if (geom.shape == TwinNodeShape.circle) {
      canvas.drawCircle(node.position, geom.size / 2, fillPaint);
      canvas.drawCircle(node.position, geom.size / 2, strokePaint);
    }
  }

  void _drawHexagon(Canvas canvas, Offset center, double size, Paint fillPaint, Paint strokePaint) {
    final path = Path();
    final radius = size / 2;
    for (int i = 0; i < 6; i++) {
      final angle = math.pi / 3 * i - math.pi / 2;
      final point = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );
      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    path.close();
    canvas.drawPath(path, fillPaint);
    canvas.drawPath(path, strokePaint);
  }

  void _drawSelectionRing(Canvas canvas, TwinNode node) {
    final geom = DigitalTwinLanguage.nodeGeometry[node.type]!;
    
    // Animated pulsing scale - Electric Pulse effect
    final pulse = math.sin(animationTick * math.pi * 6); // Faster pulse for Mission Control feel
    final dynamicGap = DigitalTwinLanguage.selectionRingGap + (3.0 * pulse);
    final radius = (geom.size / 2) + dynamicGap;
    
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..color = DigitalTwinLanguage.selectionRingColor.withValues(alpha: 0.8 + 0.2 * pulse)
      ..strokeWidth = DigitalTwinLanguage.selectionRingWidth;
      
    canvas.drawCircle(node.position, radius, paint);
  }

  void _drawLabel(Canvas canvas, TwinNode node) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: node.label,
        style: const TextStyle(
          color: DigitalTwinLanguage.labelText,
          fontSize: DigitalTwinLanguage.labelFontSize,
          fontWeight: FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    
    final geom = DigitalTwinLanguage.nodeGeometry[node.type]!;
    final offset = Offset(
      node.position.dx - textPainter.width / 2,
      node.position.dy + geom.size / 2 + 8,
    );
    
    final bgRect = Rect.fromLTWH(
      offset.dx - 4,
      offset.dy - 2,
      textPainter.width + 8,
      textPainter.height + 4,
    );
    final bgPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = DigitalTwinLanguage.labelBackground;
    canvas.drawRRect(RRect.fromRectAndRadius(bgRect, const Radius.circular(4)), bgPaint);
    
    textPainter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant TwinTopologyPainter oldDelegate) {
    return oldDelegate.topology != topology ||
           oldDelegate.states != states ||
           oldDelegate.previousStates != previousStates ||
           oldDelegate.transitionProgress != transitionProgress ||
           oldDelegate.selectedNodeId != selectedNodeId ||
           oldDelegate.hoveredNodeId != hoveredNodeId ||
           oldDelegate.animationTick != animationTick;
  }
}

class _LerpedState {
  _LerpedState({
    required this.currentFlowState,
    required this.color,
    required this.loadFactor,
    required this.anomalyScore,
    required this.pulseSpeed,
    required this.isOffline,
  });

  final FlowState currentFlowState;
  final Color color;
  final double loadFactor;
  final double anomalyScore;
  final double pulseSpeed;
  final bool isOffline;
}
