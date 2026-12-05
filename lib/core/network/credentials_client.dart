import 'package:http/http.dart' as http;

import 'credentials_client_stub.dart'
    if (dart.library.js_interop) 'credentials_client_web.dart'
    as impl;

/// Cliente HTTP que envia e recebe cookies no web (refresh token `__Host-`). Fora do web,
/// um cliente comum.
http.Client credentialsClient() => impl.credentialsClient();
