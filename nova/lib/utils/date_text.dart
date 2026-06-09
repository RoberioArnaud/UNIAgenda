/// Funcoes auxiliares para lidar com datas digitadas como texto.
class DateText {
  static const _monthLabels = [
    '',
    'JAN',
    'FEV',
    'MAR',
    'ABR',
    'MAI',
    'JUN',
    'JUL',
    'AGO',
    'SET',
    'OUT',
    'NOV',
    'DEZ',
  ];

  /// Compara datas no formato dd/mm ou dd/mm/yyyy; se nao conseguir, compara como texto.
  static int compare(String first, String second) {
    final firstDate = _parse(first);
    final secondDate = _parse(second);

    if (firstDate == null || secondDate == null) {
      return first.compareTo(second);
    }

    if (firstDate.year != null && secondDate.year != null) {
      final yearCompare = firstDate.year!.compareTo(secondDate.year!);
      if (yearCompare != 0) return yearCompare;
    }

    final monthCompare = firstDate.month.compareTo(secondDate.month);
    if (monthCompare != 0) return monthCompare;
    return firstDate.day.compareTo(secondDate.day);
  }

  /// Retorna o dia formatado com dois digitos para exibicao.
  static String dayLabel(String value) {
    final date = _parse(value);
    if (date == null) return '--';
    return date.day.toString().padLeft(2, '0');
  }

  /// Retorna o mes abreviado para exibicao.
  static String monthLabel(String value) {
    final date = _parse(value);
    if (date == null) return '';
    return _monthLabels[date.month];
  }

  /// Retorna uma data pronta para exibicao, sem deixar texto invalido quebrar o layout.
  static String displayLabel(String value) {
    final date = _parse(value);
    if (date == null) return 'Data invalida';

    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    if (date.year == null) return '$day/$month';

    return '$day/$month/${date.year.toString().padLeft(4, '0')}';
  }

  /// Confere se o texto esta no formato completo dd/mm/aaaa e se a data existe.
  static bool isCompleteDate(String value) {
    if (!RegExp(r'^\d{2}/\d{2}/\d{4}$').hasMatch(value)) return false;
    return _parse(value) != null;
  }

  static _SimpleDate? _parse(String value) {
    final parts = value.trim().split('/');
    if (parts.length != 2 && parts.length != 3) return null;

    final day = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    final year = parts.length == 3 ? int.tryParse(parts[2]) : null;

    if (day == null || month == null) return null;
    if (day < 1 || day > 31 || month < 1 || month > 12) return null;
    if (parts.length == 3 && (year == null || year < 1)) return null;
    if (year != null) {
      final date = DateTime(year, month, day);
      if (date.day != day || date.month != month || date.year != year) return null;
    }

    return _SimpleDate(day, month, year);
  }
}

class _SimpleDate {
  final int day;
  final int month;
  final int? year;

  const _SimpleDate(this.day, this.month, this.year);
}
