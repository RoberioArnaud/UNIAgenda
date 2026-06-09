import 'package:flutter/material.dart';
import '../models/index.dart';
import '../services/index.dart';
import '../widgets/index.dart';
import '../utils/index.dart';

/// Tela responsavel por listar, criar e remover disciplinas.
class DisciplinasScreen extends StatefulWidget {
  const DisciplinasScreen({super.key});

  @override
  State<DisciplinasScreen> createState() => _DisciplinasScreenState();
}

/// Controla o texto digitado e atualiza a lista de disciplinas.
class _DisciplinasScreenState extends State<DisciplinasScreen> {
  // Guarda temporariamente o nome digitado no dialog de nova disciplina.
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    // Usa a instancia unica para ler e salvar disciplinas.
    final service = StorageService.instance;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Disciplinas', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: AppSpacing.sm),
          Expanded(child: _buildList(service.disciplinas)),
          RoundedButton(label: 'Adicionar disciplina', expanded: true, onPressed: _showAddDialog),
        ],
      ),
    );
  }

  /// Monta a lista visual de disciplinas cadastradas.
  Widget _buildList(List<Disciplina> disciplinas) {
    if (disciplinas.isEmpty) {
      return const Center(child: Text('Nenhuma disciplina cadastrada.'));
    }
    return ListView.builder(
      itemCount: disciplinas.length,
      itemBuilder: (context, index) {
        final disciplina = disciplinas[index];
        final taskCount = StorageService.instance.tarefas.where((t) => t.disciplinaId == disciplina.id).length;

        return Card(
          margin: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: ListTile(
            title: Text(disciplina.nome),
            subtitle: Text('$taskCount tarefa(s) cadastrada(s)'),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => _confirmDeleteDisciplina(disciplina),
            ),
          ),
        );
      },
    );
  }

  /// Abre o formulario simples para cadastrar uma nova disciplina.
  void _showAddDialog() {
    _controller.clear();
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nova disciplina'),
          content: TextField(
            controller: _controller,
            decoration: const InputDecoration(labelText: 'Nome da disciplina'),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
            ElevatedButton(onPressed: _addDisciplina, child: const Text('Salvar')),
          ],
        );
      },
    );
  }

  /// Valida o texto digitado, cria a disciplina e salva no armazenamento.
  void _addDisciplina() {
    final name = _controller.text.trim();
    if (name.isEmpty) return;
    final service = StorageService.instance;
    service.disciplinas.add(Disciplina(id: DateTime.now().millisecondsSinceEpoch.toString(), nome: name));
    service.saveDisciplinas();
    setState(() {});
    Navigator.pop(context);
  }

  /// Pergunta se o usuario realmente quer excluir a disciplina.
  Future<void> _confirmDeleteDisciplina(Disciplina disciplina) async {
    final service = StorageService.instance;
    final linkedTasks = service.tarefas.where((t) => t.disciplinaId == disciplina.id).length;
    final message = linkedTasks == 0
        ? 'Deseja mesmo excluir esta disciplina?'
        : 'Deseja mesmo excluir esta disciplina? $linkedTasks tarefa(s) ligadas a ela tambem serao excluidas.';

    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Excluir disciplina'),
          content: Text(message),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancelar')),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.warning,
                foregroundColor: AppColors.white,
              ),
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );

    if (!mounted || shouldDelete != true) return;
    _deleteDisciplina(disciplina.id);
  }

  /// Remove a disciplina e tambem apaga as tarefas ligadas a ela.
  void _deleteDisciplina(String id) {
    final service = StorageService.instance;
    service.disciplinas.removeWhere((d) => d.id == id);
    service.tarefas.removeWhere((t) => t.disciplinaId == id);
    service.saveDisciplinas();
    service.saveTarefas();
    setState(() {});
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
