import 'package:flutter/material.dart';

enum Difficulty {
  beginner,
  intermediate,
  advanced,
}

extension DifficultyX on Difficulty {
  String get titlePt {
    return switch (this) {
      Difficulty.beginner => 'Iniciante',
      Difficulty.intermediate => 'Intermediário',
      Difficulty.advanced => 'Avançado',
    };
  }

  String get subtitlePt {
    return switch (this) {
      Difficulty.beginner => 'Widgets, layout e Dart essencial',
      Difficulty.intermediate => 'Listas, formulários e estado',
      Difficulty.advanced => 'Arquitetura, async e polimento',
    };
  }

  IconData get icon {
    return switch (this) {
      Difficulty.beginner => Icons.school_rounded,
      Difficulty.intermediate => Icons.auto_fix_high_rounded,
      Difficulty.advanced => Icons.bolt_rounded,
    };
  }

  Color get accentColor {
    return switch (this) {
      Difficulty.beginner => const Color(0xFF4ADE80),
      Difficulty.intermediate => const Color(0xFF3EE2FF),
      Difficulty.advanced => const Color(0xFFE056FD),
    };
  }

  /// Placeholder até o conteúdo ser cadastrado.
  int get plannedChapters => 5;
}
