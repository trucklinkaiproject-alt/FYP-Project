import '../../domain/entities/broker_request_entity.dart';

abstract class BrokerRequestState {
  const BrokerRequestState();
}

class BrokerRequestInitial extends BrokerRequestState {}

class BrokerRequestLoading extends BrokerRequestState {}

class BrokerRequestLoaded extends BrokerRequestState {
  final List<BrokerRequestEntity> requests;

  const BrokerRequestLoaded({required this.requests});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BrokerRequestLoaded) return false;
    if (requests.length != other.requests.length) return false;
    for (int i = 0; i < requests.length; i++) {
        if (requests[i] != other.requests[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => requests.hashCode;
}

class BrokerRequestError extends BrokerRequestState {
  final String message;

  const BrokerRequestError({required this.message});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BrokerRequestError && other.message == message;
  }

  @override
  int get hashCode => message.hashCode;
}

class BrokerQuoteSubmitted extends BrokerRequestState {}
