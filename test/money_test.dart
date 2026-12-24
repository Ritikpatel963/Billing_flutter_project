import 'package:flutter_test/flutter_test.dart';
import 'package:smartserv_pos/core/utils/money.dart';

void main() {
  group('Money', () {
    test('formats integer paise in Indian rupee format', () {
      expect(Money.format(0), 'Rs 0.00');
      expect(Money.format(102900), 'Rs 1,029.00');
      expect(Money.format(1800050), 'Rs 18,000.50');
      expect(Money.format(-500), '-Rs 5.00');
    });

    test('converts paise to editable input strings', () {
      expect(Money.toInputString(0), '0');
      expect(Money.toInputString(1800000), '18000');
      expect(Money.toInputString(102950), '1029.50');
    });

    test('parses rupee strings into integer paise', () {
      expect(Money.parseRupeesToPaise(''), 0);
      expect(Money.parseRupeesToPaise('0'), 0);
      expect(Money.parseRupeesToPaise('1029'), 102900);
      expect(Money.parseRupeesToPaise('1,029.5'), 102950);
      expect(Money.parseRupeesToPaise('1029.75'), 102975);
      expect(Money.parseRupeesToPaise('abc'), isNull);
    });
  });
}
