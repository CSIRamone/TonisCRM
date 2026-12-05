import 'package:flutter_test/flutter_test.dart';
import 'package:tonis_crm/core/auth/auth_controller.dart';
import 'package:tonis_crm/core/router/app_router.dart';
import 'package:tonis_crm/core/router/safe_next.dart';

void main() {
  group('safeNext (anti open redirect)', () {
    test('aceita caminho relativo de uma seção conhecida', () {
      expect(safeNext('/equipe'), '/equipe');
      expect(safeNext('/cobranca/pix/abc'), '/cobranca/pix/abc');
      expect(safeNext('/comissoes?x=1'), '/comissoes');
    });

    test('recusa host, esquema, barra invertida e rota desconhecida', () {
      for (final bad in [
        null,
        '',
        'equipe',
        '//evil.test/equipe',
        'https://evil.test/',
        'javascript:alert(1)',
        r'/\evil.test',
        '/admin',
        '/login',
        '/%2F%2Fevil.test',
      ]) {
        expect(safeNext(bad), '/', reason: '$bad');
      }
    });
  });

  group('authRedirect', () {
    Uri u(String s) => Uri.parse(s);

    test(
      'restaurando: rota protegida espera em /entrando guardando o destino',
      () {
        expect(
          authRedirect(AuthStatus.restoring, u('/equipe')),
          '/entrando?next=%2Fequipe',
        );
        expect(authRedirect(AuthStatus.restoring, u('/login')), isNull);
        expect(authRedirect(AuthStatus.restoring, u('/entrando')), isNull);
      },
    );

    test('sem sessão: protegida vai ao login com next seguro', () {
      expect(
        authRedirect(AuthStatus.signedOut, u('/comissoes')),
        '/login?next=%2Fcomissoes',
      );
      expect(authRedirect(AuthStatus.signedOut, u('/')), '/login');
      expect(
        authRedirect(AuthStatus.signedOut, u('/entrando?next=%2Fequipe')),
        '/login?next=%2Fequipe',
      );
      expect(
        authRedirect(
          AuthStatus.signedOut,
          u('/entrando?next=https%3A%2F%2Fevil.test'),
        ),
        '/login',
      );
      expect(authRedirect(AuthStatus.signedOut, u('/cadastro')), isNull);
    });

    test('logado: sai de /entrando para o destino; o resto fica', () {
      expect(
        authRedirect(AuthStatus.signedIn, u('/entrando?next=%2Fequipe')),
        '/equipe',
      );
      expect(
        authRedirect(AuthStatus.signedIn, u('/entrando?next=%2F%2Fevil')),
        '/',
      );
      expect(authRedirect(AuthStatus.signedIn, u('/equipe')), isNull);
    });
  });
}
