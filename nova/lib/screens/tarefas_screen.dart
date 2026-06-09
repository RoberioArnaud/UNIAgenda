import 'package:flutter/material.dart';
import '../models/index.dart';
import '../services/index.dart';
import '../utils/index.dart';

/// Tela responsavel por listar, filtrar, criar, concluir e excluir tarefas.
class TarefasScreen extends StatefulWidget {
  const TarefasScreen({super.key});

  @override
  State<TarefasScreen> createState() => _TarefasScreenState();
}

/// Guarda o estado dos campos do formulario e do filtro de disciplina.
class _TarefasScreenState extends State<TarefasScreen> {
  static const _allFilter = 'Todas';

  // Campos usados no dialog de criacao de tarefa.
  final _tituloController = TextEditingController();
  final _dataController = TextEditingController();

  // Disciplina escolhida para a nova tarefa.
  String? _selectedDisciplinaId;

  // Filtro aplicado na lista principal de tarefas.
  String _disciplinaFilter = _allFilter;

  @override
  Widget build(BuildContext context) {
    // Le disciplinas e tarefas do armazenamento compartilhado.
    final service = StorageService.instance;
    final disciplinas = service.disciplinas;

    // Se a disciplina filtrada foi excluida, volta para a lista completa.
    final filterExists = _disciplinaFilter == _allFilter || disciplinas.any((d) => d.id == _disciplinaFilter);
    if (!filterExists) _disciplinaFilter = _allFilter;

    final tarefas = _filteredTarefas(service);

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Tarefas', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              IconButton(icon: const Icon(Icons.add_circle), onPressed: _showAddDialog),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          _buildFilter(disciplinas),
          const SizedBox(height: AppSpacing.sm),
          Expanded(child: _buildList(tarefas, showDisciplina: _disciplinaFilter == _allFilter)),
        ],
      ),
    );
  }

  /// Retorna todas as tarefas ou apenas as da disciplina filtrada.
  List<Tarefa> _filteredTarefas(StorageService service) {
    final tarefas = _disciplinaFilter == _allFilter
        ? [...service.tarefas]
        : service.tarefas.where((t) => t.disciplinaId == _disciplinaFilter).toList();

    tarefas.sort((a, b) {
      if (a.concluida != b.concluida) return a.concluida ? 1 : -1;
      return DateText.compare(a.data, b.data);
    });

    return tarefas;
  }

  /// Monta o seletor usado para filtrar tarefas por disciplina.
  Widget _buildFilter(List<Disciplina> disciplinas) {
    return DropdownButtonFormField<String>(
      key: ValueKey(_disciplinaFilter),
      initialValue: _disciplinaFilter,
      decoration: const InputDecoration(labelText: 'Filtrar por disciplina'),
      items: [
        const DropdownMenuItem(value: _allFilter, child: Text('Todas as disciplinas')),
        ...disciplinas.map((d) => DropdownMenuItem(value: d.id, child: Text(d.nome))),
      ],
      onChanged: (value) {
        if (value != null) setState(() => _disciplinaFilter = value);
      },
    );
  }

  /// Monta a lista de tarefas com checkbox e botao de exclusao.
  Widget _buildList(List<Tarefa> tarefas, {required bool showDisciplina}) {
    if (tarefas.isEmpty) {
      return const Center(child: Text('Nenhuma tarefa encontrada.'));
    }

    return ListView.builder(
      itemCount: tarefas.length,
      itemBuilder: (context, index) {
        final tarefa = tarefas[index];
        final disciplina = _disciplinaNome(tarefa.disciplinaId);
        final data = DateText.displayLabel(tarefa.data);
        final subtitle = showDisciplina ? '$disciplina - $data' : data;

        return Card(
          margin: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: ListTile(
            leading: Checkbox(
              value: tarefa.concluida,
              onChanged: (_) => _toggleComplete(tarefa),
            ),
            title: Text(
              tarefa.titulo,
              style: TextStyle(
                decoration: tarefa.concluida ? TextDecoration.lineThrough : TextDecoration.none,
              ),
            ),
            subtitle: Text(subtitle),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              tooltip: 'Excluir tarefa',
              onPressed: () => _confirmDeleteTarefa(tarefa),
            ),
          ),
        );
      },
    );
  }

  /// Abre o formulario para cadastrar uma nova tarefa.
  void _showAddDialog() {
    if (StorageService.instance.disciplinas.isEmpty) {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Cadastre uma disciplina'),
            content: const Text('Antes de criar uma tarefa, cadastre pelo menos uma disciplina.'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK')),
            ],
          );
        },
      );
      return;
    }

    _tituloController.clear();
    _dataController.clear();
    _selectedDisciplinaId = StorageService.instance.disciplinas.first.id;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nova tarefa'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: _tituloController, decoration: const InputDecoration(labelText: 'Titulo')),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _dataController,
                decoration: const InputDecoration(labelText: 'Data (dd/mm/aaaa)'),
                keyboardType: TextInputType.number,
                inputFormatters: [DateInputFormatter()],
              ),
              const SizedBox(height: AppSpacing.sm),
              DropdownButtonFormField<String>(
                initialValue: _selectedDisciplinaId,
                decoration: const InputDecoration(labelText: 'Disciplina'),
                items: StorageService.instance.disciplinas
                    .map((d) => DropdownMenuItem(value: d.id, child: Text(d.nome)))
                    .toList(),
                onChanged: (value) {
                  _selectedDisciplinaId = value;
                },
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
            ElevatedButton(onPressed: _addTarefa, child: const Text('Salvar')),
          ],
        );
      },
    );
  }

  /// Valida os campos, cria a tarefa e salva no armazenamento.
  void _addTarefa() {
    final titulo = _tituloController.text.trim();
    final data = _dataController.text.trim();
    final disciplinaId = _selectedDisciplinaId;
    if (titulo.isEmpty || data.isEmpty || disciplinaId == null) return;
    if (!DateText.isCompleteDate(data)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Digite uma data valida no formato dd/mm/aaaa.')),
      );
      return;
    }

    final service = StorageService.instance;
    service.tarefas.add(Tarefa(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      titulo: titulo,
      disciplinaId: disciplinaId,
      data: data,
    ));
    service.saveTarefas();
    setState(() {});
    Navigator.pop(context);
  }

  /// Pergunta se o usuario realmente quer excluir a tarefa.
  Future<void> _confirmDeleteTarefa(Tarefa tarefa) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Excluir tarefa'),
          content: Text('Deseja mesmo excluir a atividade "${tarefa.titulo}"?'),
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
    _deleteTarefa(tarefa.id);
  }

  /// Alterna entre tarefa concluida e pendente.
  void _toggleComplete(Tarefa tarefa) {
    final service = StorageService.instance;
    final index = service.tarefas.indexWhere((t) => t.id == tarefa.id);
    if (index == -1) return;

    service.tarefas[index] = Tarefa(
      id: tarefa.id,
      titulo: tarefa.titulo,
      disciplinaId: tarefa.disciplinaId,
      data: tarefa.data,
      concluida: !tarefa.concluida,
    );
    service.saveTarefas();
    setState(() {});
  }

  /// Remove uma tarefa pelo id e salva a lista atualizada.
  void _deleteTarefa(String id) {
    final service = StorageService.instance;
    service.tarefas.removeWhere((t) => t.id == id);
    service.saveTarefas();
    setState(() {});
  }

  /// Retorna o nome da disciplina ou um texto padrao se ela nao existir mais.
  String _disciplinaNome(String disciplinaId) {
    final disciplinas = StorageService.instance.disciplinas;
    final index = disciplinas.indexWhere((d) => d.id == disciplinaId);
    if (index == -1) return 'Sem disciplina';
    return disciplinas[index].nome;
  }

  @override
  void dispose() {
    _tituloController.dispose();
    _dataController.dispose();
    super.dispose();
  }
}
