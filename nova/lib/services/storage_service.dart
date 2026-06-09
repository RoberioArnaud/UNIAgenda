import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/index.dart';

/// Centraliza o carregamento e salvamento dos dados do app.
class StorageService {
  /// Instancia unica usada pelas telas para acessar os mesmos dados.
  static final StorageService instance = StorageService._();

  // Construtor privado para impedir a criacao de varias instancias.
  StorageService._();

  // Referencia ao armazenamento local do Flutter.
  SharedPreferences? _prefs;

  /// Lista em memoria das disciplinas carregadas/salvas pelo app.
  final List<Disciplina> disciplinas = [];

  /// Lista em memoria das tarefas carregadas/salvas pelo app.
  final List<Tarefa> tarefas = [];

  /// Inicializa o armazenamento e carrega os dados ja existentes.
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    _loadDisciplinas();
    _loadTarefas();
  }

  /// Le as disciplinas salvas e preenche a lista em memoria.
  void _loadDisciplinas() {
    final raw = _prefs?.getString('disciplinas');
    if (raw == null) return;
    final list = jsonDecode(raw) as List<dynamic>;
    disciplinas
      ..clear()
      ..addAll(list.map((item) => Disciplina.fromJson(item as Map<String, dynamic>)));
  }

  /// Le as tarefas salvas e preenche a lista em memoria.
  void _loadTarefas() {
    final raw = _prefs?.getString('tarefas');
    if (raw == null) return;
    final list = jsonDecode(raw) as List<dynamic>;
    tarefas
      ..clear()
      ..addAll(list.map((item) => Tarefa.fromJson(item as Map<String, dynamic>)));
  }

  /// Salva a lista atual de disciplinas no armazenamento local.
  Future<void> saveDisciplinas() async {
    await _prefs?.setString(
      'disciplinas',
      jsonEncode(disciplinas.map((d) => d.toJson()).toList()),
    );
  }

  /// Salva a lista atual de tarefas no armazenamento local.
  Future<void> saveTarefas() async {
    await _prefs?.setString(
      'tarefas',
      jsonEncode(tarefas.map((t) => t.toJson()).toList()),
    );
  }
}
