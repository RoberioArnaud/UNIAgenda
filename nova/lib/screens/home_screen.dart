import 'package:flutter/material.dart';
import '../models/index.dart';
import '../services/index.dart';
import '../utils/index.dart';

/// Tela inicial que mostra um resumo geral da agenda.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

/// Calcula os numeros do resumo e monta os cards da tela inicial.
class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    // Busca os dados atuais do armazenamento compartilhado do app.
    final service = StorageService.instance;

    // Contadores exibidos nos cards de resumo.
    final disciplinaCount = service.disciplinas.length;
    final pendingTasks = service.tarefas.where((t) => !t.concluida).length;
    final doneTasks = service.tarefas.where((t) => t.concluida).length;

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        const Text('Resumo', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: AppSpacing.md),
        _buildCard('Disciplinas cadastradas', disciplinaCount.toString(), Icons.menu_book, AppColors.primary),
        _buildCard('Tarefas pendentes', pendingTasks.toString(), Icons.pending_actions, AppColors.warning),
        _buildCard('Tarefas concluidas', doneTasks.toString(), Icons.check_circle, AppColors.success),
        const SizedBox(height: AppSpacing.lg),
        const Text('Atividades pendentes', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: AppSpacing.sm),
        _buildPendingTasks(),
      ],
    );
  }

  /// Cria um card simples com titulo, numero e icone do resumo.
  Widget _buildCard(String title, String value, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title),
        trailing: Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
    );
  }

  /// Lista as tarefas pendentes, ordenadas pela data digitada.
  Widget _buildPendingTasks() {
    final tarefas = StorageService.instance.tarefas.where((t) => !t.concluida).toList()
      ..sort((a, b) => DateText.compare(a.data, b.data));

    if (tarefas.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.md),
          child: Text('Nenhuma atividade pendente.'),
        ),
      );
    }

    return Column(
      children: tarefas.map(_buildPendingTaskCard).toList(),
    );
  }

  /// Cria um card de pendencia com data, titulo e disciplina.
  Widget _buildPendingTaskCard(Tarefa tarefa) {
    final disciplina = _disciplinaNome(tarefa.disciplinaId);

    return Card(
      color: AppColors.surface,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Container(
              width: 4,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.warning,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tarefa.titulo,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(Icons.menu_book, size: 16, color: Colors.grey.shade600),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          disciplina,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            _DateChip(data: tarefa.data),
          ],
        ),
      ),
    );
  }

  /// Retorna o nome da disciplina ou um texto padrao se ela nao existir mais.
  String _disciplinaNome(String disciplinaId) {
    final disciplinas = StorageService.instance.disciplinas;
    final index = disciplinas.indexWhere((d) => d.id == disciplinaId);
    if (index == -1) return 'Sem disciplina';
    return disciplinas[index].nome;
  }
}

/// Chip compacto usado para mostrar a data sem quebrar o layout.
class _DateChip extends StatelessWidget {
  final String data;

  const _DateChip({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 86, maxWidth: 128),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.event, size: 16, color: Colors.grey.shade700),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              DateText.displayLabel(data),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}
