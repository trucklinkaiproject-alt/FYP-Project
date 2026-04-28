import '../../domain/entities/broker_dashboard_data_entity.dart';

class BrokerDashboardDataModel extends BrokerDashboardDataEntity {
  const BrokerDashboardDataModel({
    required super.newRequestsCount,
    required super.activeOrdersCount,
    required super.completedOrdersCount,
  });

  factory BrokerDashboardDataModel.fromJson(Map<String, dynamic> json) {
    return BrokerDashboardDataModel(
      newRequestsCount: json['newRequestsCount'],
      activeOrdersCount: json['activeOrdersCount'],
      completedOrdersCount: json['completedOrdersCount'],
    );
  }
}
