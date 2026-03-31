import 'package:flutter/material.dart';

import '../data/chapter_registry.dart';
import '../models/difficulty.dart';
import '../theme/app_theme.dart';
import 'chapter_screen.dart';

class LevelHubScreen extends StatelessWidget {
  const LevelHubScreen({super.key, required this.difficulty});

  final Difficulty difficulty;

  @override
  Widget build(BuildContext context) {
    final accent = difficulty.accentColor;

    return Scaffold(
      body: DecoratedBox(
        decoration: AppTheme.heroGradient(),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.arrow_back_rounded),
                        color: Colors.white,
                        tooltip: 'Voltar',
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              difficulty.titlePt,
                              style: Theme.of(context).textTheme.headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            Text(
                              difficulty.subtitlePt,
                              style: Theme.of(context).textTheme.bodyMedium
                                  ?.copyWith(color: AppTheme.textMuted),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _ChapterTile(
                    accent: accent,
                    difficulty: difficulty,
                    chapterNumber: 1,
                    title: 'Capítulo 1 — Fundamentos de UI',
                    locked: difficulty != Difficulty.beginner,
                    subtitle: difficulty == Difficulty.beginner
                        ? 'Trilha longa no nível iniciante: quiz, arrastar, lacunas e coding.'
                        : 'Conteúdo para este nível ainda em construção.',
                  ),
                  const SizedBox(height: 12),
                  _ChapterTile(
                    accent: accent,
                    difficulty: difficulty,
                    chapterNumber: 2,
                    title: 'Capítulo 2 — Em breve',
                    locked: true,
                    subtitle: 'Desbloqueie ao concluir o boss anterior.',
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

class _ChapterTile extends StatelessWidget {
  const _ChapterTile({
    required this.accent,
    required this.difficulty,
    required this.chapterNumber,
    required this.title,
    required this.subtitle,
    required this.locked,
  });

  final Color accent;
  final Difficulty difficulty;
  final int chapterNumber;
  final String title;
  final String subtitle;
  final bool locked;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: locked ? 0.55 : 1,
      child: Material(
        color: AppTheme.bgCard,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: locked
              ? null
              : () {
                  final spec = ChapterRegistry.chapter(
                    difficulty,
                    chapterNumber,
                  );
                  if (spec == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text(
                          'Capítulo em preparação — volte em breve.',
                        ),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: AppTheme.bgCard,
                      ),
                    );
                    return;
                  }
                  Navigator.of(context).push<void>(
                    MaterialPageRoute<void>(
                      builder: (_) => ChapterScreen(spec: spec),
                    ),
                  );
                },
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: accent.withValues(alpha: locked ? 0.08 : 0.2),
                  ),
                  child: Text(
                    '$chapterNumber',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: locked ? AppTheme.textMuted : accent,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppTheme.textMuted,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!locked)
                  Icon(Icons.play_circle_fill_rounded, color: accent, size: 36),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
