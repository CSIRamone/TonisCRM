import '../../../core/network/api_client.dart';

/// O que excluir a conta faz para quem está logado.
final class DeletionPreview {
  const DeletionPreview({
    required this.closesOrganization,
    required this.confirmation,
  });

  /// Titular: excluir a conta encerra a empresa.
  final bool closesOrganization;

  /// Texto a digitar para confirmar ("EXCLUIR" ou o nome da empresa).
  final String confirmation;
}

/// `/v1/me/deletion`.
class AccountRepository {
  AccountRepository(this._api);

  final ApiClient _api;

  Future<DeletionPreview> deletionPreview() async {
    final body = await _api.getJson('/v1/me/deletion');
    return DeletionPreview(
      closesOrganization: body['closesOrganization'] == true,
      confirmation: body['confirmation'] as String? ?? '',
    );
  }

  Future<void> deleteAccount(String confirmation) async {
    await _api.send(
      'POST',
      '/v1/me/deletion',
      body: {'confirmation': confirmation},
    );
  }
}
