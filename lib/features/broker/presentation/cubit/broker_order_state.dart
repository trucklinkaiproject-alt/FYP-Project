import '../../domain/entities/broker_order_entity.dart';

abstract class BrokerOrderState {
  const BrokerOrderState();
}

class BrokerOrderInitial extends BrokerOrderState {}

class BrokerOrderLoading extends BrokerOrderState {}

class BrokerOrderLoaded extends BrokerOrderState {
  final List<BrokerOrderEntity> orders;

  const BrokerOrderLoaded({required this.orders});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! BrokerOrderLoaded) return false;
    if (orders.length != other.orders.length) return false;
    for (int i = 0; i < orders.length; i++) {
        if (orders[i] != other.orders[i]) return false;
    }
    return true;
  }

  @override
  int get hashCode => orders.hashCode;
}

class BrokerOrderError extends BrokerOrderState {
  final String message;

  const BrokerOrderError({required this.message});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BrokerOrderError && other.message == message;
  }

  @override
  int get hashCode => message.hashCode;
}
