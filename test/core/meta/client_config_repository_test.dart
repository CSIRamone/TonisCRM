import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:tonis_crm/core/billing/billing_surface.dart';
import 'package:tonis_crm/core/meta/data/client_config_repository.dart';
import 'package:tonis_crm/core/meta/domain/client_platform.dart';
import 'package:tonis_crm/core/network/api_client.dart';

void main() {
  test('chama o endpoint do contrato e lê a resposta', () async {
    late Uri requested;
    final api = ApiClient(
      baseUrl: Uri.parse('http://api.test'),
      httpClient: MockClient((req) async {
        requested = req.url;
        return http.Response(
          jsonEncode({
            'platform': 'android',
            'minSupportedVersion': '0.2.0',
            'latestVersion': '0.3.0',
            'updateRequired': true,
            'updateUrl': 'https://download.tonis.test/app.apk',
            'billingSurface': 'checkoutLink',
            'serverTime': '2026-12-04T15:59:35-03:00',
          }),
          200,
          headers: {'content-type': 'application/json'},
        );
      }),
    );

    final config = await ClientConfigRepository(
      api,
    ).fetch(platform: ClientPlatform.android, appVersion: '0.1.0');

    expect(requested.path, '/v1/meta/client-config');
    expect(requested.queryParameters, {
      'platform': 'android',
      'appVersion': '0.1.0',
    });
    expect(config.updateRequired, isTrue);
    expect(config.billingSurface, BillingSurface.checkoutLink);
  });

  test('plataforma atual', () {
    expect(ClientPlatform.current(isWeb: true), ClientPlatform.web);
    expect(
      ClientPlatform.current(isWeb: false, platform: TargetPlatform.android),
      ClientPlatform.android,
    );
    expect(
      ClientPlatform.current(isWeb: false, platform: TargetPlatform.iOS),
      ClientPlatform.ios,
    );
    expect(
      ClientPlatform.current(isWeb: false, platform: TargetPlatform.macOS),
      ClientPlatform.web,
    );
  });
}
