/// Datas exibidas no fuso do negócio (America/Sao_Paulo, UTC-3 fixo desde 2019).
///
/// Não usa o fuso do aparelho: um vendedor viajando deve ver a mesma data de corte que o
/// servidor calcula.
const Duration _saoPauloOffset = Duration(hours: -3);

DateTime _inBusinessZone(DateTime instant) =>
    instant.toUtc().add(_saoPauloOffset);

/// `dd/MM/yyyy`.
String formatBusinessDate(DateTime instant) {
  final d = _inBusinessZone(instant);
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(d.day)}/${two(d.month)}/${d.year}';
}

/// `HH:mm` no fuso do negócio.
String formatBusinessTime(DateTime instant) {
  final d = _inBusinessZone(instant);
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(d.hour)}:${two(d.minute)}';
}

/// Dias de calendário (no fuso do negócio) entre [now] e [instant]; negativo se já passou.
int businessDaysUntil(DateTime instant, {required DateTime now}) {
  DateTime day(DateTime t) {
    final d = _inBusinessZone(t);
    return DateTime.utc(d.year, d.month, d.day);
  }

  return day(instant).difference(day(now)).inDays;
}
