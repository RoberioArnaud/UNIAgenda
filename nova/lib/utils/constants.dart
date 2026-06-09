import 'package:flutter/material.dart';

/// Cores reutilizadas para manter o visual do app consistente.
class AppColors {
  /// Cor principal usada em barras, botoes e destaques.
  static const primary = Color(0xFF5B2C6F);

  /// Cor de fundo das telas.
  static const background = Color(0xFFF2F3F5);

  /// Cor de superficie para cards e areas claras.
  static const surface = Color(0xFFFFFFFF);

  /// Branco usado em textos/elementos sobre fundos escuros.
  static const white = Color(0xFFFFFFFF);

  /// Cor usada para estados positivos.
  static const success = Color(0xFF27AE60);

  /// Cor usada para alertas ou acoes destrutivas.
  static const warning = Color(0xFFEB5757);
}

/// Espacamentos padronizados para margem, padding e separadores.
class AppSpacing {
  /// Espacamento extra pequeno.
  static const double xs = 8;

  /// Espacamento pequeno.
  static const double sm = 12;

  /// Espacamento medio.
  static const double md = 16;

  /// Espacamento grande.
  static const double lg = 24;
}
