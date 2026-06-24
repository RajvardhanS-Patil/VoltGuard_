import 'package:flutter/material.dart';

import '../../../../core/theme/color_tokens.dart';
import '../../domain/ai_advisor_report.dart';

class AiAdvisorReportCard extends StatelessWidget {
  const AiAdvisorReportCard({
    super.key,
    required this.report,
  });

  final AiAdvisorReport report;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: VGColors.surface1,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: VGColors.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: VGColors.primary.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              border: Border(bottom: BorderSide(color: VGColors.primary.withValues(alpha: 0.3))),
            ),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome, color: VGColors.primary),
                const SizedBox(width: 12),
                const Text(
                  'VOLTGUARD AI INTELLIGENCE',
                  style: TextStyle(
                    color: VGColors.primary,
                    fontSize: 14,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: VGColors.surface0,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: VGColors.primary.withValues(alpha: 0.5)),
                  ),
                  child: const Text(
                    'HIGH CONFIDENCE',
                    style: TextStyle(color: VGColors.primary, fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Summary
                Text(
                  report.summary,
                  style: const TextStyle(
                    color: VGColors.textPrimary,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 32),

                // Root Cause & Confidence
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'ROOT CAUSE',
                            style: TextStyle(color: VGColors.textSecondary, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            report.rootCause,
                            style: const TextStyle(color: VGColors.danger, fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'CONFIDENCE SCORE',
                            style: TextStyle(color: VGColors.textSecondary, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text(
                                '\${report.confidenceScore}%',
                                style: const TextStyle(color: VGColors.textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(4),
                                  child: LinearProgressIndicator(
                                    value: report.confidenceScore / 100,
                                    backgroundColor: VGColors.surface3,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      report.confidenceScore > 90 ? VGColors.danger : VGColors.warning,
                                    ),
                                    minHeight: 8,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                const Divider(color: VGColors.borderSubtle),
                const SizedBox(height: 24),

                // Supporting Evidence & Risk Explanation
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'SUPPORTING EVIDENCE',
                            style: TextStyle(color: VGColors.textSecondary, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                          ),
                          const SizedBox(height: 12),
                          ...report.supportingEvidence.map((evidence) => Padding(
                            padding: const EdgeInsets.only(bottom: 8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(top: 6.0, right: 8.0),
                                  child: Icon(Icons.circle, size: 6, color: VGColors.primary),
                                ),
                                Expanded(
                                  child: Text(evidence, style: const TextStyle(color: VGColors.textSecondary, fontSize: 14, height: 1.4)),
                                ),
                              ],
                            ),
                          )),
                        ],
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: VGColors.surface2,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: VGColors.borderSubtle),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Icon(Icons.trending_up, color: VGColors.warning, size: 16),
                                SizedBox(width: 8),
                                Text(
                                  'RISK EXPLANATION',
                                  style: TextStyle(color: VGColors.warning, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              report.riskExplanation,
                              style: const TextStyle(color: VGColors.textPrimary, fontSize: 14, height: 1.5),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                const Divider(color: VGColors.borderSubtle),
                const SizedBox(height: 24),

                // Recommendations
                const Text(
                  'INVESTIGATION RECOMMENDATIONS',
                  style: TextStyle(color: VGColors.textSecondary, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1.0),
                ),
                const SizedBox(height: 16),
                ...report.recommendations.map((rec) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: VGColors.surface0,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: VGColors.borderSubtle),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_box_outline_blank, color: VGColors.textDisabled, size: 20),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(rec, style: const TextStyle(color: VGColors.textPrimary, fontSize: 14)),
                      ),
                    ],
                  ),
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
