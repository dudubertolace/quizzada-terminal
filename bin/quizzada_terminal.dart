import 'dart:io';

import 'package:quizzada_terminal/jogador.dart'; // ao rodar dart analyze, foi apresentado erro e sugerido importar o arquivo usando 'package: ...'
import 'package:quizzada_terminal/partida.dart';
import 'package:quizzada_terminal/data/fake_quiz_service.dart';
import 'package:quizzada_terminal/data/quiz_service.dart';
import 'package:quizzada_terminal/data/servidor_indisponivel_exception.dart';

Future<List<Map<String, dynamic>>> buscarPerguntasComTentativas(
  QuizService service,
) async {
  for (var tentativa = 1; tentativa <= 3; tentativa++) {
    try {
      print('Buscando perguntas no serivdor...');
      return await service.buscarPerguntas();
    } on ServidorIndisponivelException catch (erro) {
      print('Tentativa $tentativa: $erro');

      if (tentativa == 3) {
        rethrow;
      }

      print('Tentando novamente... \n');
    }
  }

  return [];
}

Future<void> main() async {
  print('QUIZ DE FUTEBOL');

  final service = FakeQuizService(
    falhasAntesDeResponder: 3,
  ); // FakeQuizService(falhasAntesDeResponder: 3)

  String nome = '';

  while (nome.isEmpty) {
    print('\nDigite seu nome:');

    final entrada = stdin.readLineSync();
    nome = entrada?.trim() ?? '';

    if (nome.isEmpty) {
      print('Nome inválido! Digite novamente.');
    }
  }

  print('\nEscolha a dificuldade:');
  print('1 - Somente perguntas fáceis');
  print('2 - Somente perguntas difíceis');
  print('3 - Todas as perguntas');

  String filtro = '';

  while (filtro != '1' && filtro != '2' && filtro != '3') {
    print('\nSua escolha:');

    final entrada = stdin.readLineSync();
    filtro = entrada?.trim() ?? '';

    if (filtro != '1' && filtro != '2' && filtro != '3') {
      print('Opção inválida! Escolha 1, 2 ou 3.');
    }
  }

  print('\nCarregando dados do servidor...');

  final cronometro = Stopwatch()..start();

  try {
    final resultados = await Future.wait<Object>([
      buscarPerguntasComTentativas(service),
      service.buscarRanking(),
    ]);

    cronometro.stop();

    final perguntas = resultados[0] as List<Map<String, dynamic>>;
    final ranking = resultados[1] as List<Map<String, dynamic>>;

    print(
      '\nDados carregados em '
      '${cronometro.elapsed.inSeconds} segundos!',
    );

    print('\n===== SALA DE JOGADORES =====');

    await for (final nomeJogador in service.jogadoresEntrando()) {
      print('$nomeJogador entrou na sala!');
    }

    final jogador = Jogador(nome: nome);

    final partida = Partida.criar(
      jogador: jogador,
      filtro: filtro,
      dadosPerguntas: perguntas,
    );

    partida.iniciar();

    final rankingFinal = <Map<String, dynamic>>[
      ...ranking,
      {'nome': jogador.nome, 'pontos': jogador.pontos, 'jogadorAtual': true},
    ];

    rankingFinal.sort((a, b) {
      return (b['pontos'] as int).compareTo(a['pontos'] as int);
    });

    print('\n===== RANKING FINAL =====');

    for (var i = 0; i < rankingFinal.length; i++) {
      final jogadorRanking = rankingFinal[i];

      final destaque = jogadorRanking['jogadorAtual'] == true
          ? '  <-- Você!'
          : '';

      print(
        '${i + 1}º lugar: ${jogadorRanking['nome']} - '
        '${jogadorRanking['pontos']} pontos$destaque',
      );
    }
  } on ServidorIndisponivelException catch (erro) {
    print('Não foi possível carregar as perguntas: $erro');
  }
}
