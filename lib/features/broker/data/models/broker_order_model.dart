import '../../domain/entities/broker_order_entity.dart';

class BrokerOrderModel extends BrokerOrderEntity {
  const BrokerOrderModel({
    required super.id,
    required super.routeFrom,
    required super.routeTo,
    required super.transporterName,
    required super.status,
    required super.date,
  });

  factory BrokerOrderModel.fromJson(Map<String, dynamic> json) {
    return BrokerOrderModel(
      id: json['id'],
      routeFrom: json['routeFrom'],
      routeTo: json['routeTo'],
      transporterName: json['transporterName'],
      status: json['status'],
      date: json['date'],
    );
  }
}
