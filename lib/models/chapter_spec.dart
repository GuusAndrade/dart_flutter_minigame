import 'challenge.dart';
import 'difficulty.dart';

class ChapterSpec {
  const ChapterSpec({
    required this.difficulty,
    required this.chapterNumber,
    required this.title,
    required this.subtitle,
    required this.challenges,
  });

  final Difficulty difficulty;
  final int chapterNumber;
  final String title;
  final String subtitle;
  final List<Challenge> challenges;

  Challenge? get boss {
    for (final c in challenges) {
      if (c.isBoss) return c;
    }
    return null;
  }

  Iterable<Challenge> get regularChallenges =>
      challenges.where((c) => !c.isBoss);
}
