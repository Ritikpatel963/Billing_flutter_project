import 'package:intl/intl.dart';

/// Pure integer-paise money helpers (never stores money as double).
abstract final class Money {
  static final NumberFormat _inrFormat = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '',
    decimalDigits: 2,
  );

  /// Formats integer paise as `Rs 1,029.00`.
  static String format(int paise) {
    final negative = paise < 0;
    final absPaise = paise.abs();
    final rupees = absPaise ~/ 100;
    final remPaise = absPaise % 100;
    final formatted = _inrFormat.format(rupees + remPaise / 100).trim();
    return negative ? '-Rs $formatted' : 'Rs $formatted';
  }

  /// Formats integer paise for a plain editable numeric input (e.g. `0` or `12500.50`).
  static String toInputString(int paise) {
    final negative = paise < 0;
    final absPaise = paise.abs();
    final rupees = absPaise ~/ 100;
    final remPaise = absPaise % 100;
    final sign = negative ? '-' : '';
    if (remPaise == 0) return '$sign$rupees';
    final frac = remPaise.toString().padLeft(2, '0');
    return '$sign$rupees.$frac';
  }

  /// Parses a rupee string (e.g. `"1029"`, `"1029.5"`, `"1,029.50"`) into integer paise.
  /// Returns `null` if invalid.
  static int? parseRupeesToPaise(String raw) {
    final cleaned = raw.trim().replaceAll(',', '').replaceAll('Rs', '').trim();
    if (cleaned.isEmpty) return 0;

    final match = RegExp(r'^(-?)(\d+)(?:\.(\d{1,2}))?$').firstMatch(cleaned);
    if (match == null) return null;

    final isNegative = match.group(1) == '-';
    final rupees = int.tryParse(match.group(2) ?? '0');
    if (rupees == null) return null;

    final fracRaw = match.group(3) ?? '';
    final fracPadded = fracRaw.padRight(2, '0');
    final remPaise = int.tryParse(fracPadded) ?? 0;
    final total = rupees * 100 + remPaise;
    return isNegative ? -total : total;
  }
}
