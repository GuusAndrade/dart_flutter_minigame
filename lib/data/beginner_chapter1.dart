import '../models/challenge.dart';
import '../models/chapter_spec.dart';
import '../models/difficulty.dart';

final ChapterSpec beginnerChapter1 = ChapterSpec(
  difficulty: Difficulty.beginner,
  chapterNumber: 1,
  title: 'Fundamentos de UI',
  subtitle: 'Material, layout em coluna e widgets que você usa todo dia.',
  challenges: [
    Challenge(
      id: 'b1_q1_quiz_material',
      title: 'Raiz do app',
      description:
          'Todo app Flutter precisa de um ponto de entrada que configure tema, rotas e acessibilidade.',
      objective: 'Escolha o widget que costuma ser a raiz de um app Material.',
      payload: QuizPayload(
        question: 'Qual widget é o mais comum como raiz de um app Material?',
        options: const ['MaterialApp', 'Scaffold', 'Container', 'runApp'],
        correctIndex: 0,
      ),
      hints: const [
        'Pense no que envolve o app inteiro e oferece `theme`, `home` e rotas.',
        '`runApp` é uma função, não um widget de UI.',
        'A resposta começa com "Material" e termina com "App".',
      ],
      flutterWeight: 0.7,
    ),
    Challenge(
      id: 'b1_q2_codefill_mainaxis',
      title: 'Alinhamento na coluna',
      description:
          'Em um `Column`, o eixo principal é vertical. O alinhamento nesse eixo é controlado por uma propriedade específica.',
      objective:
          'Complete a linha com o alinhamento que centraliza os filhos na vertical.',
      payload: CodeFillPayload(
        lineBefore: 'mainAxisAlignment: ',
        lineAfter: ',',
        choices: const [
          'MainAxisAlignment.center',
          'CrossAxisAlignment.center',
          'MainAxisAlignment.spaceAround',
          'AxisAlignment.middle',
        ],
        correctIndex: 0,
      ),
      hints: const [
        'O eixo principal de uma Column é vertical; `mainAxisAlignment` controla esse eixo.',
        '`CrossAxisAlignment` é para o eixo horizontal (cruzado).',
        'Para centrar na vertical: `MainAxisAlignment.center`.',
      ],
      flutterWeight: 0.75,
    ),
    Challenge(
      id: 'b1_q3_drag_widget',
      title: 'Quem empilha?',
      description:
          'Alguns widgets organizam filhos em camadas; outros, em linha ou coluna.',
      objective:
          'Arraste o nome do widget que sobrepõe filhos uns sobre os outros (eixo Z).',
      payload: DragSinglePayload(
        question: 'Qual widget posiciona filhos em pilha (um sobre o outro)?',
        options: const ['Stack', 'Column', 'Row', 'Wrap'],
        correct: 'Stack',
      ),
      hints: const [
        'Pense em sobreposição visual, como um cartão sobre outro.',
        'Começa com "S" e rima com "track" em inglês.',
        'A API usa `children` e `alignment` com `Alignment`.',
      ],
      flutterWeight: 0.7,
    ),
    Challenge(
      id: 'b1_boss_scaffold',
      title: 'Boss: anatomia da tela',
      description:
          'Uma tela típica Material combina estrutura, área de conteúdo e às vezes um botão flutuante.',
      objective:
          'Marque a afirmação correta sobre a combinação Scaffold + body + FAB.',
      payload: QuizPayload(
        question:
            'Qual afirmação descreve melhor o papel do `Scaffold` em relação ao `MaterialApp`?',
        options: const [
          '`MaterialApp` define o tema global; `Scaffold` estrutura uma tela com `appBar`, `body` e áreas opcionais.',
          '`Scaffold` substitui o `MaterialApp` como raiz do aplicativo.',
          '`MaterialApp` só serve para apps iOS; no Android usa-se apenas `Scaffold`.',
          '`Scaffold` não pode ter `FloatingActionButton`; isso é exclusivo de `CupertinoPageScaffold`.',
        ],
        correctIndex: 0,
      ),
      hints: const [
        'Um é a casca do app inteiro; o outro é o esqueleto de uma tela.',
        'O FAB é filho opcional do Scaffold, não do MaterialApp.',
        'A primeira opção separa bem responsabilidades: tema/rotas vs. layout de tela.',
      ],
      isBoss: true,
      flutterWeight: 0.65,
    ),
  ],
);
