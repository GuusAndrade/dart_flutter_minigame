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
      id: 'b1_q4_quiz_stateful',
      title: 'Interatividade e estado',
      description:
          'Widgets podem ser estáticos (stateless) ou mudar ao longo do tempo (stateful).',
      objective:
          'Escolha a afirmação correta sobre `setState` e `StatefulWidget`.',
      payload: QuizPayload(
        question: 'O que `setState` faz em um `StatefulWidget`?',
        options: const [
          'Marca o widget como “sujo” e agenda um rebuild para refletir mudanças de estado.',
          'Reinicia o app e apaga todo o estado global.',
          'Substitui o `MaterialApp` por um `CupertinoApp`.',
          'Compila o Dart para Kotlin automaticamente.',
        ],
        correctIndex: 0,
      ),
      hints: const [
        'Pense em “mudou algo → preciso redesenhar a UI”.',
        '`setState` não apaga estado sozinho; ele sinaliza mudança.',
        'A resposta correta fala em rebuild e mudança de estado.',
      ],
      flutterWeight: 0.72,
    ),
    Challenge(
      id: 'b1_q5_code_type_row_cross',
      title: 'Coding: alinhamento no Row',
      description:
          'Em um `Row`, o eixo principal é horizontal. O eixo cruzado é vertical.',
      objective:
          'Digite o alinhamento do eixo cruzado que centraliza verticalmente os filhos.',
      payload: CodeTypePayload(
        lineBefore: 'crossAxisAlignment: ',
        lineAfter: ',',
        expected: 'CrossAxisAlignment.center',
        placeholder: 'CrossAxisAlignment...',
      ),
      hints: const [
        'No `Row`, `crossAxisAlignment` controla o eixo vertical (cruzado).',
        'Não confunda com `MainAxisAlignment` (horizontal no Row).',
        'Para centralizar no eixo cruzado: `CrossAxisAlignment.center`.',
      ],
      flutterWeight: 0.78,
    ),
    Challenge(
      id: 'b1_q6_quiz_expanded',
      title: 'Flex e espaço sobrando',
      description:
          'Em `Row`/`Column`, o widget `Expanded` participa do layout flex.',
      objective: 'Escolha a descrição correta sobre `Expanded`.',
      payload: QuizPayload(
        question: 'Qual é o papel principal do `Expanded` dentro de um `Row`?',
        options: const [
          'Distribui o espaço flexível restante entre os filhos, forçando o filho a ocupar essa fatia.',
          'Define padding externo automático em todos os lados.',
          'Cria uma lista virtualizada infinita.',
          'Substitui o `Navigator` para navegação declarativa.',
        ],
        correctIndex: 0,
      ),
      hints: const [
        'Pense em “sobrou espaço no eixo principal — quem expande?”.',
        'Não é padding; padding costuma ser `Padding`/`EdgeInsets`.',
        'A resposta correta fala em espaço flexível/flex.',
      ],
      flutterWeight: 0.74,
    ),
    Challenge(
      id: 'b1_q7_code_type_sizedbox',
      title: 'Coding: espaço fixo',
      description:
          '`SizedBox` é um dos jeitos mais simples de reservar espaço ou fixar tamanho.',
      objective: 'Digite um `SizedBox` com altura 12 (use `const`).',
      payload: CodeTypePayload(
        lineBefore: 'child: ',
        lineAfter: '(child: Text(\'Oi\')),',
        expected: 'const SizedBox(height: 12)',
        placeholder: 'const SizedBox(...)',
      ),
      hints: const [
        'Você quer apenas altura fixa: `SizedBox(height: ...)`.',
        'Se os argumentos forem compile-time constants, prefira `const`.',
        'Exemplo mental: `const SizedBox(height: 12)`.',
      ],
      flutterWeight: 0.76,
    ),
    Challenge(
      id: 'b1_q8_codefill_padding',
      title: 'Padding com EdgeInsets',
      description:
          '`Padding` aplica `EdgeInsets` para empurrar o conteúdo para dentro.',
      objective: 'Complete com o construtor mais comum para padding uniforme.',
      payload: CodeFillPayload(
        lineBefore: 'padding: EdgeInsets.',
        lineAfter: '(16.0),',
        choices: const [
          'all',
          'symmetric',
          'only',
          'lerp',
        ],
        correctIndex: 0,
      ),
      hints: const [
        'Uniforme em todos os lados costuma ser `EdgeInsets.all(...)`.',
        '`symmetric` é quando vertical/horizontal são diferentes.',
        '`only` é quando você escolhe lados específicos.',
      ],
      flutterWeight: 0.75,
    ),
    Challenge(
      id: 'b1_q9_quiz_listview_builder',
      title: 'Listas longas',
      description:
          'Para listas grandes, construir itens sob demanda melhora performance.',
      objective: 'Escolha a API recomendada para listas longas.',
      payload: QuizPayload(
        question:
            'Qual construtor de `ListView` cria itens sob demanda (lazy) conforme o scroll?',
        options: const [
          'ListView.builder',
          'ListView( children: [...] )',
          'GridView.count',
          'SingleChildScrollView',
        ],
        correctIndex: 0,
      ),
      hints: const [
        'Evite criar mil widgets de uma vez com `children: [...]`.',
        'O “builder” cria itens à medida que entram na tela.',
        'Documentação oficial fala em “long lists” e `ListView.builder`.',
      ],
      flutterWeight: 0.73,
    ),
    Challenge(
      id: 'b1_q10_drag_positioned',
      title: 'Stack + posicionamento',
      description:
          'Dentro de um `Stack`, você pode posicionar filhos com offsets.',
      objective:
          'Arraste o widget usado para posicionar um filho com `top/left/right/bottom`.',
      payload: DragSinglePayload(
        question:
            'Qual widget posiciona um filho dentro de um `Stack` usando offsets?',
        options: const ['Positioned', 'Align', 'Center', 'Expanded'],
        correct: 'Positioned',
      ),
      hints: const [
        '`Align` e `Center` existem, mas offsets explícitos costumam ser `Positioned`.',
        '`Expanded` é de flex (`Row`/`Column`), não de `Stack`.',
        'O nome já sugere “posição”.',
      ],
      flutterWeight: 0.72,
    ),
    Challenge(
      id: 'b1_q11_quiz_const',
      title: 'Performance: const',
      description:
          'Widgets imutáveis com valores constantes podem reduzir trabalho em rebuilds.',
      objective: 'Escolha a melhor prática relacionada a `const` em widgets.',
      payload: QuizPayload(
        question: 'Por que usar `const` em construtores de widget quando possível?',
        options: const [
          'Ajuda o Flutter a reutilizar a mesma instância e reduzir trabalho em rebuilds.',
          'Garante que o widget nunca será reconstruído, mesmo quando o pai muda.',
          'É obrigatório para qualquer widget com filhos.',
          'Substitui testes automatizados.',
        ],
        correctIndex: 0,
      ),
      hints: const [
        'Pense em canonicalização/reuso — não é “nunca rebuild”.',
        'A documentação de performance recomenda `const` quando dá.',
        'A alternativa correta fala em reutilização/reduzir trabalho.',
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
