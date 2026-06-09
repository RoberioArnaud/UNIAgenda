import 'package:flutter/material.dart';
import '../models/index.dart';
import '../services/index.dart';
import '../utils/index.dart';

/// Tela que mostra todas as tarefas em ordem de data.
class CalendarioScreen extends StatelessWidget {
  const CalendarioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Copia a lista antes de ordenar para nao alterar a ordem original salva.
    final tarefas = StorageService.instance.tarefas;
    final tarefasOrdenadas = [...tarefas]..sort((a, b) => DateText.compare(a.data, b.data));

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        _buildHeader(tarefasOrdenadas.length),
        const SizedBox(height: AppSpacing.md),
        if (tarefasOrdenadas.isEmpty)
          _buildEmptyState()
        else
          ...tarefasOrdenadas.map(_buildAgendaCard),
      ],
    );
  }

  /// Mostra um cabecalho compacto, ja que o AppBar tambem exibe "Calendario".
  Widget _buildHeader(int total) {
    return Row(
      children: [
        const Expanded(
          child: Text('Agenda de atividades', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ),
        _CountChip(total: total),
      ],
    );
  }

  /// Mensagem exibida quando ainda nao existem tarefas cadastradas.
  Widget _buildEmptyState() {
    return Card(
      color: AppColors.surface,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: const Padding(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Text('Nenhuma atividade cadastrada.'),
      ),
    );
  }

  /// Monta cada card do calendario com data, tarefa, disciplina e status.
  Widget _buildAgendaCard(Tarefa tarefa) {
    final disciplina = _disciplinaNome(tarefa.disciplinaId);
    final statusColor = tarefa.concluida ? AppColors.success : AppColors.warning;
    final statusLabel = tarefa.concluida ? 'Concluida' : 'Pendente';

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    tarefa.titulo,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                _StatusPill(label: statusLabel, color: statusColor),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Icon(Icons.menu_book, size: 17, color: Colors.grey.shade600),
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
            const SizedBox(height: AppSpacing.sm),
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

/// Chip que mostra a quantidade total de atividades no calendario.
class _CountChip extends StatelessWidget {
  final int total;

  const _CountChip({required this.total});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Text('$total item(s)', style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
    );
  }
}

/// Chip horizontal para a data; nao estoura mesmo quando a data salva e invalida.
class _DateChip extends StatelessWidget {
  final String data;

  const _DateChip({required this.data});

  @override
  Widget build(BuildContext context) {
    final label = DateText.displayLabel(data);
    final isInvalid = label == 'Data invalida';

    return DecoratedBox(
      decoration: BoxDecoration(
        color: isInvalid ? AppColors.warning : AppColors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: isInvalid ? AppColors.warning : Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.event, size: 16, color: isInvalid ? AppColors.white : Colors.grey.shade700),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: isInvalid ? AppColors.white : Colors.black87,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Marcador visual do estado da tarefa.
class _StatusPill extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusPill({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Text(
          label,
          style: const TextStyle(color: AppColors.white, fontSize: 12, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
