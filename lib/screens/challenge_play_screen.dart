import 'dart:math';

import 'package:flutter/material.dart';

import '../models/challenge.dart';
import '../theme/app_theme.dart';
import '../utils/code_answer.dart';

class ChallengePlayScreen extends StatefulWidget {
  const ChallengePlayScreen({
    super.key,
    required this.challenge,
    required this.accent,
  });

  final Challenge challenge;
  final Color accent;

  @override
  State<ChallengePlayScreen> createState() => _ChallengePlayScreenState();
}

class _ChallengePlayScreenState extends State<ChallengePlayScreen> {
  int? _quizSelection;
  int? _fillChoiceIndex;
  String? _dragSelection;
  late List<String> _dragOrder;
  TextEditingController? _codeController;

  Challenge get _c => widget.challenge;

  @override
  void initState() {
    super.initState();
    final p = _c.payload;
    if (p is DragSinglePayload) {
      _dragOrder = List<String>.from(p.options)..shuffle(Random());
    } else {
      _dragOrder = [];
    }
    if (p is CodeTypePayload) {
      _codeController = TextEditingController();
    }
  }

  @override
  void dispose() {
    _codeController?.dispose();
    super.dispose();
  }

  bool get _canSubmit {
    final p = _c.payload;
    return switch (p) {
      QuizPayload() => _quizSelection != null,
      CodeFillPayload() => _fillChoiceIndex != null,
      DragSinglePayload() => _dragSelection != null,
      CodeTypePayload() =>
        (_codeController?.text.trim().isNotEmpty ?? false),
    };
  }

  bool _evaluate() {
    final p = _c.payload;
    return switch (p) {
      QuizPayload(:final correctIndex) => _quizSelection == correctIndex,
      CodeFillPayload(:final correctIndex) => _fillChoiceIndex == correctIndex,
      DragSinglePayload(:final correct) => _dragSelection == correct,
      CodeTypePayload(:final expected) => typedAnswerMatches(
          _codeController?.text ?? '',
          expected,
        ),
    };
  }

  void _submit() {
    if (!_canSubmit) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Escolha uma resposta antes de verificar.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    final ok = _evaluate();
    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Correto! +XP (em breve: contagem real)'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppTheme.success.withValues(alpha: 0.9),
        ),
      );
      Navigator.of(context).pop(true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Ainda não — use as dicas ou tente de novo.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red.shade800,
        ),
      );
    }
  }

  void _openHints() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTheme.bgCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.lightbulb_outline_rounded,
                        color: widget.accent),
                    const SizedBox(width: 8),
                    Text(
                      'Dicas',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ..._c.hints.asMap().entries.map(
                  (e) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${e.key + 1}.',
                            style: TextStyle(
                              color: widget.accent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              e.value,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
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
                    padding: const EdgeInsets.fromLTRB(8, 4, 12, 0),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(false),
                          icon: const Icon(Icons.close_rounded),
                          color: Colors.white,
                          tooltip: 'Fechar',
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _c.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                _c.isBoss ? 'Boss' : 'Desafio',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(
                                      color: _c.isBoss
                                          ? AppTheme.accentGold
                                          : AppTheme.textMuted,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            _c.description,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppTheme.textMuted,
                                  height: 1.45,
                                ),
                          ),
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: widget.accent.withValues(alpha: 0.35),
                              ),
                              color: Colors.black.withValues(alpha: 0.2),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.track_changes_rounded,
                                    color: widget.accent, size: 20),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    _c.objective,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(height: 1.35),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 22),
                          _PayloadBody(
                            payload: _c.payload,
                            accent: widget.accent,
                            quizSelection: _quizSelection,
                            onQuizChanged: (i) =>
                                setState(() => _quizSelection = i),
                            fillChoiceIndex: _fillChoiceIndex,
                            onFillChanged: (i) =>
                                setState(() => _fillChoiceIndex = i),
                            dragSelection: _dragSelection,
                            dragOrder: _dragOrder,
                            onDragSelected: (s) =>
                                setState(() => _dragSelection = s),
                            codeController: _codeController,
                            onCodeChanged: (_) => setState(() {}),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                    child: Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: _openHints,
                            icon: const Icon(Icons.tips_and_updates_outlined),
                            label: const Text('Dicas'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppTheme.textMuted,
                              side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.2),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: FilledButton.icon(
                            onPressed: _submit,
                            icon: const Icon(Icons.verified_outlined),
                            label: const Text('Verificar'),
                            style: FilledButton.styleFrom(
                              backgroundColor: widget.accent,
                              foregroundColor: Colors.black87,
                              padding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                          ),
                        ),
                      ],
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

class _PayloadBody extends StatelessWidget {
  const _PayloadBody({
    required this.payload,
    required this.accent,
    required this.quizSelection,
    required this.onQuizChanged,
    required this.fillChoiceIndex,
    required this.onFillChanged,
    required this.dragSelection,
    required this.dragOrder,
    required this.onDragSelected,
    required this.codeController,
    required this.onCodeChanged,
  });

  final ChallengePayload payload;
  final Color accent;
  final int? quizSelection;
  final ValueChanged<int> onQuizChanged;
  final int? fillChoiceIndex;
  final ValueChanged<int?> onFillChanged;
  final String? dragSelection;
  final List<String> dragOrder;
  final ValueChanged<String> onDragSelected;
  final TextEditingController? codeController;
  final ValueChanged<String> onCodeChanged;

  @override
  Widget build(BuildContext context) {
    return switch (payload) {
      final QuizPayload q => _QuizBlock(
          payload: q,
          accent: accent,
          selection: quizSelection,
          onChanged: onQuizChanged,
        ),
      final CodeFillPayload f => _CodeFillBlock(
          payload: f,
          accent: accent,
          selection: fillChoiceIndex,
          onChanged: onFillChanged,
        ),
      final DragSinglePayload d => _DragBlock(
          payload: d,
          accent: accent,
          selection: dragSelection,
          order: dragOrder,
          onSelected: onDragSelected,
        ),
      final CodeTypePayload t => _CodeTypeBlock(
          payload: t,
          accent: accent,
          controller: codeController,
          onChanged: onCodeChanged,
        ),
    };
  }
}

class _QuizBlock extends StatelessWidget {
  const _QuizBlock({
    required this.payload,
    required this.accent,
    required this.selection,
    required this.onChanged,
  });

  final QuizPayload payload;
  final Color accent;
  final int? selection;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          payload.question,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 12),
        ...payload.options.asMap().entries.map((e) {
          final i = e.key;
          final text = e.value;
          final selected = selection == i;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: selected
                  ? accent.withValues(alpha: 0.15)
                  : AppTheme.bgCard,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                onTap: () => onChanged(i),
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 12,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        selected
                            ? Icons.radio_button_checked_rounded
                            : Icons.radio_button_off_rounded,
                        color: selected ? accent : AppTheme.textMuted,
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Text(text)),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _CodeFillBlock extends StatelessWidget {
  const _CodeFillBlock({
    required this.payload,
    required this.accent,
    required this.selection,
    required this.onChanged,
  });

  final CodeFillPayload payload;
  final Color accent;
  final int? selection;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Complete o trecho:',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.black.withValues(alpha: 0.35),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  payload.lineBefore,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 13,
                    height: 1.5,
                    color: Colors.white70,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: _ChoiceChipDropdown(
                    accent: accent,
                    choices: payload.choices,
                    valueIndex: selection,
                    onChanged: onChanged,
                  ),
                ),
                Text(
                  payload.lineAfter,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 13,
                    height: 1.5,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _CodeTypeBlock extends StatelessWidget {
  const _CodeTypeBlock({
    required this.payload,
    required this.accent,
    required this.controller,
    required this.onChanged,
  });

  final CodeTypePayload payload;
  final Color accent;
  final TextEditingController? controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Digite o trecho (modo coding):',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 12),
        Text(
          'Dica: aceitamos pequenas variações de espaço e `;` no final.',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.textMuted,
              ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.black.withValues(alpha: 0.35),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  payload.lineBefore,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 13,
                    height: 1.5,
                    color: Colors.white70,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(minWidth: 220),
                    child: SizedBox(
                      height: 44,
                      child: TextField(
                        controller: controller,
                        onChanged: onChanged,
                        maxLines: 1,
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 13,
                          height: 1.4,
                          color: Colors.white,
                        ),
                        decoration: InputDecoration(
                          isDense: true,
                          hintText: payload.placeholder,
                          hintStyle: TextStyle(
                            fontFamily: 'monospace',
                            color: AppTheme.textMuted,
                          ),
                          filled: true,
                          fillColor: accent.withValues(alpha: 0.08),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: accent.withValues(alpha: 0.45),
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: accent.withValues(alpha: 0.35),
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: accent, width: 1.2),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 10,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Text(
                  payload.lineAfter,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 13,
                    height: 1.5,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ChoiceChipDropdown extends StatelessWidget {
  const _ChoiceChipDropdown({
    required this.accent,
    required this.choices,
    required this.valueIndex,
    required this.onChanged,
  });

  final Color accent;
  final List<String> choices;
  final int? valueIndex;
  final ValueChanged<int?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: accent.withValues(alpha: 0.5)),
        color: accent.withValues(alpha: 0.08),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<int>(
          value: valueIndex,
          hint: const Text('…'),
          isDense: true,
          dropdownColor: AppTheme.bgCard,
          style: const TextStyle(
            fontFamily: 'monospace',
            fontSize: 12,
            color: Colors.white,
          ),
          items: [
            for (var i = 0; i < choices.length; i++)
              DropdownMenuItem(
                value: i,
                child: Text(
                  choices[i],
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                ),
              ),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _DragBlock extends StatelessWidget {
  const _DragBlock({
    required this.payload,
    required this.accent,
    required this.selection,
    required this.order,
    required this.onSelected,
  });

  final DragSinglePayload payload;
  final Color accent;
  final String? selection;
  final List<String> order;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          payload.question,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 14),
        Text(
          'Toque ou arraste para a área destacada:',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.textMuted,
              ),
        ),
        const SizedBox(height: 12),
        DragTarget<String>(
          onAcceptWithDetails: (details) => onSelected(details.data),
          builder: (context, candidate, rejected) {
            final highlight = candidate.isNotEmpty;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: highlight
                      ? accent
                      : Colors.white.withValues(alpha: 0.15),
                  width: highlight ? 2 : 1,
                ),
                color: highlight
                    ? accent.withValues(alpha: 0.12)
                    : Colors.black.withValues(alpha: 0.25),
              ),
              child: Center(
                child: Text(
                  selection ?? 'Solte aqui',
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: selection != null ? accent : AppTheme.textMuted,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final word in order)
              Draggable<String>(
                data: word,
                feedback: Material(
                  color: Colors.transparent,
                  child: _Token(word: word, accent: accent, elevated: true),
                ),
                childWhenDragging: Opacity(
                  opacity: 0.35,
                  child: _Token(word: word, accent: accent),
                ),
                child: GestureDetector(
                  onTap: () => onSelected(word),
                  child: _Token(word: word, accent: accent),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _Token extends StatelessWidget {
  const _Token({
    required this.word,
    required this.accent,
    this.elevated = false,
  });

  final String word;
  final Color accent;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppTheme.bgCard,
        border: Border.all(color: accent.withValues(alpha: 0.45)),
        boxShadow: elevated
            ? [
                BoxShadow(
                  color: accent.withValues(alpha: 0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Text(
        word,
        style: const TextStyle(
          fontFamily: 'monospace',
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
