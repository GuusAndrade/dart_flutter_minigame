/// Conteúdo de um desafio — [QuizPayload], [CodeFillPayload] ou [DragSinglePayload].
sealed class ChallengePayload {
  const ChallengePayload();
}

final class QuizPayload extends ChallengePayload {
  const QuizPayload({
    required this.question,
    required this.options,
    required this.correctIndex,
  }) : assert(correctIndex >= 0 && correctIndex < options.length);

  final String question;
  final List<String> options;
  final int correctIndex;
}

final class CodeFillPayload extends ChallengePayload {
  const CodeFillPayload({
    required this.lineBefore,
    required this.lineAfter,
    required this.choices,
    required this.correctIndex,
  }) : assert(correctIndex >= 0 && correctIndex < choices.length);

  /// Trecho antes da lacuna (ex.: `mainAxisAlignment: `).
  final String lineBefore;

  final String lineAfter;

  final List<String> choices;
  final int correctIndex;
}

final class DragSinglePayload extends ChallengePayload {
  const DragSinglePayload({
    required this.question,
    required this.options,
    required this.correct,
  });

  final String question;
  final List<String> options;
  final String correct;
}

final class CodeTypePayload extends ChallengePayload {
  const CodeTypePayload({
    required this.lineBefore,
    required this.lineAfter,
    required this.expected,
    this.placeholder = 'digite aqui',
  });

  final String lineBefore;
  final String lineAfter;
  final String expected;
  final String placeholder;
}

class Challenge {
  const Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.objective,
    required this.payload,
    required this.hints,
    this.isBoss = false,
    this.flutterWeight = 0.65,
  });

  final String id;
  final String title;
  final String description;
  final String objective;
  final ChallengePayload payload;
  final List<String> hints;
  final bool isBoss;
  final double flutterWeight;
}
