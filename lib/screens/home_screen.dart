import 'package:flutter/material.dart';

import '../models/difficulty.dart';
import '../theme/app_theme.dart';
import '../widgets/level_gate_card.dart';
import '../widgets/xp_header.dart';
import 'level_hub_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _maxContentWidth = 720.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: AppTheme.heroGradient(),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _HeroTitle(),
                        const SizedBox(height: 28),
                        const XpHeader(),
                        const SizedBox(height: 28),
                        Text(
                          'Escolha seu caminho',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: AppTheme.textMuted,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList.separated(
                itemBuilder: (context, index) {
                  final d = Difficulty.values[index];
                  return Center(
                    child: ConstrainedBox(
                      constraints:
                          const BoxConstraints(maxWidth: _maxContentWidth),
                      child: LevelGateCard(
                        difficulty: d,
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => LevelHubScreen(difficulty: d),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
                separatorBuilder: (_, _) => const SizedBox(height: 16),
                itemCount: Difficulty.values.length,
              ),
            ),
            SliverToBoxAdapter(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: _maxContentWidth),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 28, 20, 40),
                    child: _FooterNote(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: LinearGradient(
                  colors: [
                    AppTheme.accentMagenta.withValues(alpha: 0.35),
                    AppTheme.accentCyan.withValues(alpha: 0.25),
                  ],
                ),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.12),
                ),
              ),
              child: const Icon(
                Icons.videogame_asset_rounded,
                color: Colors.white,
                size: 26,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Dart & Flutter\nCode Quest',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                      letterSpacing: -0.5,
                    ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Desafios variados, bosses por capítulo e dicas quando travar — '
          'tudo em Flutter Web.',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppTheme.textMuted,
                height: 1.45,
              ),
        ),
      ],
    );
  }
}

class _FooterNote extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.black.withValues(alpha: 0.22),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.auto_awesome, color: AppTheme.accentGold, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Em breve: capítulos com 10–20 desafios, arrastar trechos de código, '
              'editor embutido e ranking local.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppTheme.textMuted,
                    height: 1.4,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
