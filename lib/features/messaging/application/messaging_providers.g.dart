// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'messaging_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(messagingRepository)
final messagingRepositoryProvider = MessagingRepositoryProvider._();

final class MessagingRepositoryProvider
    extends
        $FunctionalProvider<
          MessagingRepository,
          MessagingRepository,
          MessagingRepository
        >
    with $Provider<MessagingRepository> {
  MessagingRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'messagingRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$messagingRepositoryHash();

  @$internal
  @override
  $ProviderElement<MessagingRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MessagingRepository create(Ref ref) {
    return messagingRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MessagingRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MessagingRepository>(value),
    );
  }
}

String _$messagingRepositoryHash() =>
    r'f0836b09e3b2b515937c57557262d6b8ae59c92e';

@ProviderFor(messageTemplates)
final messageTemplatesProvider = MessageTemplatesProvider._();

final class MessageTemplatesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<MessageTemplate>>,
          List<MessageTemplate>,
          FutureOr<List<MessageTemplate>>
        >
    with
        $FutureModifier<List<MessageTemplate>>,
        $FutureProvider<List<MessageTemplate>> {
  MessageTemplatesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'messageTemplatesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$messageTemplatesHash();

  @$internal
  @override
  $FutureProviderElement<List<MessageTemplate>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<MessageTemplate>> create(Ref ref) {
    return messageTemplates(ref);
  }
}

String _$messageTemplatesHash() => r'25b3a167b39c9341cd79d27575306982c87d74fa';

@ProviderFor(contactLog)
final contactLogProvider = ContactLogFamily._();

final class ContactLogProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ContactLogEntry>>,
          List<ContactLogEntry>,
          FutureOr<List<ContactLogEntry>>
        >
    with
        $FutureModifier<List<ContactLogEntry>>,
        $FutureProvider<List<ContactLogEntry>> {
  ContactLogProvider._({
    required ContactLogFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'contactLogProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$contactLogHash();

  @override
  String toString() {
    return r'contactLogProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ContactLogEntry>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ContactLogEntry>> create(Ref ref) {
    final argument = this.argument as String;
    return contactLog(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ContactLogProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$contactLogHash() => r'ef7cc6c4d2ad7f3c6c5025c78ab52870ebdfdaa6';

final class ContactLogFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ContactLogEntry>>, String> {
  ContactLogFamily._()
    : super(
        retry: null,
        name: r'contactLogProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ContactLogProvider call(String customerId) =>
      ContactLogProvider._(argument: customerId, from: this);

  @override
  String toString() => r'contactLogProvider';
}

@ProviderFor(messagingViewer)
final messagingViewerProvider = MessagingViewerProvider._();

final class MessagingViewerProvider
    extends
        $FunctionalProvider<
          AsyncValue<MessagingViewer>,
          MessagingViewer,
          FutureOr<MessagingViewer>
        >
    with $FutureModifier<MessagingViewer>, $FutureProvider<MessagingViewer> {
  MessagingViewerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'messagingViewerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$messagingViewerHash();

  @$internal
  @override
  $FutureProviderElement<MessagingViewer> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<MessagingViewer> create(Ref ref) {
    return messagingViewer(ref);
  }
}

String _$messagingViewerHash() => r'03b8958d557e8e1bfea351ca938ed341992aa194';
