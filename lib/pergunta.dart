import 'dificuldade.dart';

class Pergunta {
  final String texto;
  final List<String> alternativas;
  final String alternativaCerta;
  final Dificuldade dificuldade;

  Pergunta({
    required this.texto,
    required this.alternativas,
    required this.alternativaCerta,
    required this.dificuldade,
  });

  factory Pergunta.fromMap(Map<String, dynamic> map) {
    return Pergunta(
      texto: map['texto'] as String,
      alternativas: List<String>.from(map['alternativas']),
      alternativaCerta: map['alternativaCerta'] as String,
      dificuldade: Dificuldade.values.byName(map['dificuldade'] as String),
    );
  }
}
