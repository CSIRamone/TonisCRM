import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/network/api_exception.dart';
import 'package:tonis_crm/core/network/idempotency_key.dart';
import 'package:tonis_crm/core/network/problem_messages.dart';
import 'package:tonis_crm/core/network/retry_policy.dart';

void main() {
  test('chave de idempotência é UUID v4 e não se repete', () {
    final keys = {for (var i = 0; i < 200; i++) newIdempotencyKey()};
    expect(keys, hasLength(200));
    for (final k in keys) {
      expect(
        k,
        matches(
          RegExp(
            r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
          ),
        ),
      );
    }
  });

  test('só falha de rede é repetida automaticamente, até 3 vezes', () {
    const net = NetworkFailure('timeout');
    expect(apiRetry(0, net), const Duration(milliseconds: 500));
    expect(apiRetry(2, net), const Duration(seconds: 2));
    expect(apiRetry(3, net), isNull);
    expect(
      apiRetry(
        0,
        const ApiProblem(status: 403, code: 'forbidden-role', title: ''),
      ),
      isNull,
    );
    expect(apiRetry(0, const UnexpectedResponse(500)), isNull);
  });

  test('mensagens vêm do código, não do título do servidor', () {
    expect(
      problemMessage(
        const ApiProblem(status: 409, code: 'seat-limit-reached', title: 'X'),
      ),
      contains('vagas'),
    );
    expect(
      problemMessage(
        const ApiProblem(status: 500, code: 'novo-codigo', title: 'interno'),
      ),
      'Não foi possível concluir. Tente de novo.',
    );
    expect(problemMessage(const NetworkFailure('x')), contains('conexão'));
  });
}
