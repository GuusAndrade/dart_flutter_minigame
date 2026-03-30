import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class XpHeader extends StatelessWidget {
  const XpHeader({
    super.key,
    this.levelLabel = 'Nível 1',
    this.rankLabel = 'Recruta do código',
    this.progress = 0.12,
  });

  final String levelLabel;
  final String rankLabel;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.bgCard.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.military_tech_rounded, color: AppTheme.accentGold),
              const SizedBox(width: 8),
              Text(
                '$levelLabel — $rankLabel',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
              ),
              const Spacer(),
              Text(
                '${(progress * 100).round()} XP',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppTheme.accentCyan,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 10,
              backgroundColor: Colors.white.withValues(alpha: 0.08),
              color: AppTheme.accentCyan,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Complete desafios para subir de rank — conteúdo em expansão.',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppTheme.textMuted,
                ),
          ),
        ],
      ),
    );
  }
}
