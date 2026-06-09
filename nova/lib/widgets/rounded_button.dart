import 'package:flutter/material.dart';

/// Botao reutilizavel com bordas arredondadas e opcao de ocupar a largura toda.
class RoundedButton extends StatelessWidget {
  /// Texto exibido dentro do botao.
  final String label;

  /// Acao executada quando o usuario toca no botao.
  final VoidCallback onPressed;

  /// Define se o botao deve ocupar toda a largura disponivel.
  final bool expanded;

  const RoundedButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.expanded = false,
  });

  @override
  Widget build(BuildContext context) {
    // Cria o botao base usado nas duas variacoes de tamanho.
    final button = ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(120, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(label),
    );

    // Quando expanded for true, envolve o botao em um SizedBox de largura total.
    return expanded ? SizedBox(width: double.infinity, child: button) : button;
  }
}
