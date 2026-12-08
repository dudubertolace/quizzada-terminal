import 'dart:io'; // le o que o jogador digita
import 'dart:math'; // faz parte do meu bonus escolhido, vai embaralhar as alternativas

import 'jogador.dart';
import 'pergunta.dart';
import 'dificuldade.dart';
import 'resposta_invalida.dart';

const letrasAlternativas = ['A', 'B', 'C', 'D'];

class Partida {
  final Jogador jogador;
  final List<Pergunta> perguntas;
  int acertos = 0;

  Partida({required this.jogador, required this.perguntas});

  factory Partida.criar({
    required Jogador jogador,
    required String filtro,
    required List<Map<String, dynamic>> dadosPerguntas,
  }) {
    final perguntasConvertidas = dadosPerguntas
        .map((map) => Pergunta.fromMap(map))
        .toList();

    final perguntasFiltradas = perguntasConvertidas.where((pergunta) {
      if (filtro == '1') {
        return pergunta.dificuldade == Dificuldade.facil;
      }

      if (filtro == '2') {
        return pergunta.dificuldade == Dificuldade.dificil;
      }

      return true;
    }).toList();

    final random = Random();

    final perguntasEmbaralhadas = perguntasFiltradas.map((pergunta) {
      final alternativas = List<String>.from(pergunta.alternativas);

      final indiceCerto = letrasAlternativas.indexOf(pergunta.alternativaCerta);

      final respostaCerta = alternativas[indiceCerto];

      alternativas.shuffle(random);

      final novaAlternativaCerta =
          letrasAlternativas[alternativas.indexOf(respostaCerta)];

      return Pergunta(
        texto: pergunta.texto,
        alternativas: alternativas,
        alternativaCerta: novaAlternativaCerta,
        dificuldade: pergunta.dificuldade,
      );
    }).toList();

    return Partida(jogador: jogador, perguntas: perguntasEmbaralhadas);
  }

  int get totalPontos => perguntas.fold(
    0,
    (total, pergunta) => total + pergunta.dificuldade.pontos,
  );

  void iniciar() {
    print('QUIZ DE FUTEBOL');
    print('Bem vindo, ${jogador.nome}!\n');

    for (var i = 0; i < perguntas.length; i++) {
      final pergunta = perguntas[i];

      print('Pergunta ${i + 1}/${perguntas.length}: ${pergunta.texto}\n');

      for (var j = 0; j < pergunta.alternativas.length; j++) {
        print('${letrasAlternativas[j]}) ${pergunta.alternativas[j]}');
      }

      var respostaValida = false;

      while (!respostaValida) {
        print('\nDigite a letra da alternativa correta:');

        try {
          final entrada = stdin.readLineSync();
          final resposta = entrada?.trim().toUpperCase() ?? '';

          if (resposta.isEmpty) {
            throw RespostaInvalidaException('Digite uma resposta!');
          }

          if (!letrasAlternativas.contains(resposta) ||
              letrasAlternativas.indexOf(resposta) >=
                  pergunta.alternativas.length) {
            throw RespostaInvalidaException('Escolha uma alternativa válida!');
          }

          if (resposta == pergunta.alternativaCerta) {
            print('\nResposta correta!');
            jogador.somaPontos(pergunta.dificuldade.pontos);
            acertos++;
          } else {
            print('\nResposta incorreta!');
          }

          final indiceCerto = letrasAlternativas.indexOf(
            pergunta.alternativaCerta,
          );

          print(
            'Resposta certa: ${pergunta.alternativaCerta}) - ${pergunta.alternativas[indiceCerto]}',
          );

          respostaValida = true;
        } on RespostaInvalidaException catch (erro) {
          print('\n$erro');
        }
      }
    }

    print('===== RESULTADO FINAL =====');
    print('Jogador: ${jogador.nome}');
    print('Pontuação: ${jogador.pontos}');
    print('Pontuação máxima: $totalPontos');
    print('Acertos: $acertos de ${perguntas.length}');
  }
}
