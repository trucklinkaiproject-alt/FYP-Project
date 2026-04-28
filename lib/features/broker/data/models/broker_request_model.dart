import '../../domain/entities/broker_request_entity.dart';

class BrokerRequestModel extends BrokerRequestEntity {
  const BrokerRequestModel({
    required super.id,
    required super.customerName,
    required super.date,
    required super.routeFrom,
    required super.routeTo,
    required super.itemDetails,
    required super.weight,
    required super.units,
    required super.additionalNotes,
    required super.status,
  });

  factory BrokerRequestModel.fromJson(Map<String, dynamic> json) {
    return BrokerRequestModel(
      id: json['id'],
      customerName: json['customerName'],
      date: json['date'],
      routeFrom: json['routeFrom'],
      routeTo: json['routeTo'],
      itemDetails: json['itemDetails'],
      weight: json['weight'],
      units: json['units'],
      additionalNotes: json['additionalNotes'],
      status: json['status'],
    );
  }
}
