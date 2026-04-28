import '../../domain/entities/broker_dashboard_data_entity.dart';

abstract class BrokerDashboardState {
  const BrokerDashboardState();
}

class BrokerDashboardInitial extends BrokerDashboardState {}

class BrokerDashboardLoading extends BrokerDashboardState {}

class BrokerDashboardLoaded extends BrokerDashboardState {
  final BrokerDashboardDataEntity data;

  const BrokerDashboardLoaded({required this.data});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BrokerDashboardLoaded && other.data == data;
  }

  @override
  int get hashCode => data.hashCode;
}

class BrokerDashboardError extends BrokerDashboardState {
  final String message;

  const BrokerDashboardError({required this.message});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BrokerDashboardError && other.message == message;
  }

  @override
  int get hashCode => message.hashCode;
}
