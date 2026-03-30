import 'package:flutter/material.dart';

import '../models/challenge.dart';
import '../models/chapter_spec.dart';
import '../models/difficulty.dart';
import '../theme/app_theme.dart';
import 'challenge_play_screen.dart';

class ChapterScreen extends StatefulWidget {
  const ChapterScreen({super.key, required this.spec});

  final ChapterSpec spec;

  @override
  State<ChapterScreen> createState() => _ChapterScreenState();
}

class _ChapterScreenState extends State<ChapterScreen> {
  final Set<String> _completed = {};

  Difficulty get _d => widget.spec.difficulty;

  Color get _accent => _d.accentColor;

  @override
  Widget build(BuildContext context) {
    final spec = widget.spec;
    final total = spec.challenges.length;
    final done = _completed.length;

    return Scaffold(
      body: DecoratedBox(
        decoration: AppTheme.heroGradient(),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 4, 16, 0),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.arrow_back_rounded),
                          color: Colors.white,
                          tooltip: 'Voltar',
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                spec.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                spec.subtitle,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(color: AppTheme.textMuted),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                    child: _ProgressStrip(
                      accent: _accent,
                      done: done,
                      total: total,
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                      itemCount: spec.challenges.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final c = spec.challenges[index];
                        final isDone = _completed.contains(c.id);
                        return _ChallengeRow(
                          index: index + 1,
                          challenge: c,
                          accent: _accent,
                          completed: isDone,
                          onTap: () async {
                            final ok = await Navigator.of(context).push<bool>(
                              MaterialPageRoute<bool>(
                                builder: (_) => ChallengePlayScreen(
                                  challenge: c,
                                  accent: _accent,
                                ),
                              ),
                            );
                            if (ok == true && mounted) {
                              setState(() => _completed.add(c.id));
                            }
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressStrip extends StatelessWidget {
  const _ProgressStrip({
    required this.accent,
    required this.done,
    required this.total,
  });

  final Color accent;
  final int done;
  final int total;

  @override
  Widget build(BuildContext context) {
    final p = total == 0 ? 0.0 : done / total;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: AppTheme.bgCard.withValues(alpha: 0.9),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.emoji_events_outlined, size: 18, color: accent),
              const SizedBox(width: 8),
              Text(
                'Progresso do capítulo',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const Spacer(),
              Text(
                '$done / $total',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppTheme.textMuted,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: p.clamp(0.0, 1.0),
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.08),
              color: accent,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChallengeRow extends StatelessWidget {
  const _ChallengeRow({
    required this.index,
    required this.challenge,
    required this.accent,
    required this.completed,
    required this.onTap,
  });

  final int index;
  final Challenge challenge;
  final Color accent;
  final bool completed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final boss = challenge.isBoss;
    return Material(
      color: AppTheme.bgCard,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: LinearGradient(
                    colors: boss
                        ? [
                            AppTheme.accentGold.withValues(alpha: 0.35),
                            accent.withValues(alpha: 0.2),
                          ]
                        : [
                            accent.withValues(alpha: 0.25),
                            accent.withValues(alpha: 0.08),
                          ],
                  ),
                ),
                child: Icon(
                  boss ? Icons.shield_rounded : Icons.flag_rounded,
                  color: boss ? AppTheme.accentGold : accent,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (boss)
                          Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: Text(
                              'BOSS',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: AppTheme.accentGold,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.8,
                                  ),
                            ),
                          ),
                        Expanded(
                          child: Text(
                            challenge.title,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      challenge.objective,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppTheme.textMuted,
                            height: 1.3,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              if (completed)
                Icon(Icons.check_circle_rounded, color: AppTheme.success)
              else
                Icon(Icons.play_circle_outline_rounded, color: accent),
            ],
          ),
        ),
      ),
    );
  }
}
