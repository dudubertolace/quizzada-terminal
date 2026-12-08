import 'dados_perguntas.dart';
import 'quiz_service.dart';
import 'servidor_indisponivel_exception.dart';

class FakeQuizService implements QuizService {
  final int falhasAntesDeResponder;
  int tentativas = 0;

  FakeQuizService({this.falhasAntesDeResponder = 1});

  @override
  Future<List<Map<String, dynamic>>> buscarPerguntas() async {
    await Future.delayed(Duration(seconds: 2));

    tentativas++;

    if (tentativas <= falhasAntesDeResponder) {
      throw ServidorIndisponivelException('O servidor não respondeu.');
    }

    return dadosPerguntas;
  }

  @override
  Future<List<Map<String, dynamic>>> buscarRanking() async {
    await Future.delayed(Duration(seconds: 3));

    return [
      {'nome': 'Bia', 'pontos': 90},
      {'nome': 'Caio', 'pontos': 60},
      {'nome': 'Duda', 'pontos': 30},
    ];
  }

  @override
  Stream<String> jogadoresEntrando() async* {
    await Future.delayed(Duration(seconds: 1));
    yield 'Bia';

    await Future.delayed(Duration(seconds: 1));
    yield 'Caio';

    await Future.delayed(Duration(seconds: 1));
    yield 'Duda';
  }
}
