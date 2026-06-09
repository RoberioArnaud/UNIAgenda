/// Modelo que representa uma tarefa ou atividade da agenda.
class Tarefa {
  /// Identificador unico da tarefa.
  final String id;

  /// Texto principal exibido para o usuario.
  final String titulo;

  /// Id da disciplina a qual esta tarefa pertence.
  final String disciplinaId;

  /// Data digitada pelo usuario, no formato usado pela interface.
  final String data;

  /// Indica se a tarefa ja foi marcada como concluida.
  final bool concluida;

  Tarefa({
    required this.id,
    required this.titulo,
    required this.disciplinaId,
    required this.data,
    this.concluida = false,
  });

  /// Reconstrui uma tarefa a partir dos dados salvos em JSON.
  factory Tarefa.fromJson(Map<String, dynamic> json) {
    return Tarefa(
      id: json['id'] as String,
      titulo: json['titulo'] as String,
      disciplinaId: json['disciplinaId'] as String,
      data: json['data'] as String,
      concluida: json['concluida'] as bool? ?? false,
    );
  }

  /// Converte a tarefa para JSON antes de salvar no armazenamento local.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'disciplinaId': disciplinaId,
      'data': data,
      'concluida': concluida,
    };
  }
}
