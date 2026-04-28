import '../../domain/entities/broker_document_entity.dart';

class BrokerDocumentModel extends BrokerDocumentEntity {
  const BrokerDocumentModel({
    required super.id,
    required super.orderId,
    required super.date,
    required super.routeFrom,
    required super.routeTo,
    required super.weight,
    required super.units,
    required super.itemDetails,
    required super.transporterName,
  });

  factory BrokerDocumentModel.fromJson(Map<String, dynamic> json) {
    return BrokerDocumentModel(
      id: json['id'],
      orderId: json['orderId'],
      date: json['date'],
      routeFrom: json['routeFrom'],
      routeTo: json['routeTo'],
      weight: json['weight'],
      units: json['units'],
      itemDetails: json['itemDetails'],
      transporterName: json['transporterName'],
    );
  }
}
