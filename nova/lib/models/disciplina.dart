/// Modelo que representa uma disciplina cadastrada pelo usuario.
class Disciplina {
  /// Identificador unico usado para ligar tarefas a esta disciplina.
  final String id;

  /// Nome exibido nas listas e seletores do app.
  final String nome;

  Disciplina({required this.id, required this.nome});

  /// Cria uma Disciplina a partir dos dados salvos em JSON.
  factory Disciplina.fromJson(Map<String, dynamic> json) {
    return Disciplina(
      id: json['id'] as String,
      nome: json['nome'] as String,
    );
  }

  /// Converte a disciplina para JSON antes de salvar no armazenamento local.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
    };
  }
}
