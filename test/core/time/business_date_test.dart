import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/time/business_date.dart';

void main() {
  test('data no fuso de São Paulo, não no do aparelho', () {
    // 02:00Z ainda é o dia anterior em São Paulo.
    expect(formatBusinessDate(DateTime.utc(2026, 12, 19, 2)), '18/12/2026');
    expect(formatBusinessDate(DateTime.utc(2026, 12, 19, 3)), '19/12/2026');
    expect(
      formatBusinessDate(DateTime.parse('2026-01-05T23:30:00-03:00')),
      '05/01/2026',
    );
  });

  test('dias de calendário até a data', () {
    final now = DateTime.parse('2026-12-04T23:00:00-03:00');
    expect(
      businessDaysUntil(DateTime.parse('2026-12-05T00:10:00-03:00'), now: now),
      1,
    );
    expect(
      businessDaysUntil(DateTime.parse('2026-12-04T08:00:00-03:00'), now: now),
      0,
    );
    expect(
      businessDaysUntil(DateTime.parse('2026-12-18T10:00:00-03:00'), now: now),
      14,
    );
    expect(
      businessDaysUntil(DateTime.parse('2026-12-01T10:00:00-03:00'), now: now),
      -3,
    );
  });
}
