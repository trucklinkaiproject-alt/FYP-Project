import '../../domain/entities/transporter_entity.dart';

abstract class BrokerTransportState {
  const BrokerTransportState();
}

class BrokerTransportInitial extends BrokerTransportState {}

class BrokerTransportLoading extends BrokerTransportState {}

class BrokerTransportLoaded extends BrokerTransportState {
  final List<TransporterEntity> transporters;
  final String? selectedTransporterId;

  const BrokerTransportLoaded({
    required this.transporters,
    this.selectedTransporterId,
  });

  BrokerTransportLoaded copyWith({
    List<TransporterEntity>? transporters,
    String? selectedTransporterId,
  }) {
    return BrokerTransportLoaded(
      transporters: transporters ?? this.transporters,
      selectedTransporterId: selectedTransporterId ?? this.selectedTransporterId,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BrokerTransportLoaded) return false;
    if (selectedTransporterId != other.selectedTransporterId) return false;
    if (transporters.length != other.transporters.length) return false;
    for (int i = 0; i < transporters.length; i++) {
        if (transporters[i] != other.transporters[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => transporters.hashCode ^ selectedTransporterId.hashCode;
}

class BrokerTransportError extends BrokerTransportState {
  final String message;

  const BrokerTransportError({required this.message});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BrokerTransportError && other.message == message;
  }

  @override
  int get hashCode => message.hashCode;
}

class BrokerTransportAssigned extends BrokerTransportState {}
