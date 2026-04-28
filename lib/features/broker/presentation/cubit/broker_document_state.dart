import '../../domain/entities/broker_document_entity.dart';

abstract class BrokerDocumentState {
  const BrokerDocumentState();
}

class BrokerDocumentInitial extends BrokerDocumentState {}

class BrokerDocumentLoading extends BrokerDocumentState {}

class BrokerDocumentLoaded extends BrokerDocumentState {
  final BrokerDocumentEntity document;

  const BrokerDocumentLoaded({required this.document});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BrokerDocumentLoaded && other.document == document;
  }

  @override
  int get hashCode => document.hashCode;
}

class BrokerDocumentError extends BrokerDocumentState {
  final String message;

  const BrokerDocumentError({required this.message});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BrokerDocumentError && other.message == message;
  }

  @override
  int get hashCode => message.hashCode;
}
