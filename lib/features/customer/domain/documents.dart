/// CPF e CNPJ (inclusive o CNPJ alfanumérico). Espelho da validação do servidor, só para
/// avisar cedo no formulário; quem decide é o servidor.
abstract final class Documents {
  static String normalize(String raw) =>
      raw.replaceAll(RegExp(r'[\s./-]'), '').toUpperCase();

  static bool isCpf(String doc) {
    if (!RegExp(r'^[0-9]{11}$').hasMatch(doc) || _allSame(doc)) return false;
    int digit(int length) {
      var sum = 0;
      for (var i = 0; i < length; i++) {
        sum += (doc.codeUnitAt(i) - 48) * (length + 1 - i);
      }
      final r = (sum * 10) % 11;
      return r == 10 ? 0 : r;
    }

    return digit(9) == doc.codeUnitAt(9) - 48 &&
        digit(10) == doc.codeUnitAt(10) - 48;
  }

  static bool isCnpj(String doc) {
    if (!RegExp(r'^[0-9A-Z]{12}[0-9]{2}$').hasMatch(doc) || _allSame(doc)) {
      return false;
    }
    int digit(int length) {
      var sum = 0;
      var weight = length - 7;
      for (var i = 0; i < length; i++) {
        sum += (doc.codeUnitAt(i) - 48) * weight;
        weight = weight == 2 ? 9 : weight - 1;
      }
      final r = sum % 11;
      return r < 2 ? 0 : 11 - r;
    }

    return digit(12) == doc.codeUnitAt(12) - 48 &&
        digit(13) == doc.codeUnitAt(13) - 48;
  }

  /// 52998224725 → 529.982.247-25; 11222333000181 → 11.222.333/0001-81.
  static String format(String doc) {
    if (doc.length == 11) {
      return '${doc.substring(0, 3)}.${doc.substring(3, 6)}.'
          '${doc.substring(6, 9)}-${doc.substring(9)}';
    }
    if (doc.length == 14) {
      return '${doc.substring(0, 2)}.${doc.substring(2, 5)}.'
          '${doc.substring(5, 8)}/${doc.substring(8, 12)}-${doc.substring(12)}';
    }
    return doc;
  }

  static bool _allSame(String doc) => doc.split('').every((c) => c == doc[0]);
}

/// Telefone guardado como dígitos com o código do país (5511987654321 → (11) 98765-4321).
String formatPhone(String digits) {
  if (digits.startsWith('55') && (digits.length == 12 || digits.length == 13)) {
    final ddd = digits.substring(2, 4);
    final n = digits.substring(4);
    final split = n.length - 4;
    return '($ddd) ${n.substring(0, split)}-${n.substring(split)}';
  }
  return '+$digits';
}
