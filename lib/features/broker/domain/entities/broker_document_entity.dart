class BrokerDocumentEntity {
  final String id;
  final String orderId;
  final String date;
  final String routeFrom;
  final String routeTo;
  final String weight;
  final int units;
  final String itemDetails;
  final String transporterName;

  const BrokerDocumentEntity({
    required this.id,
    required this.orderId,
    required this.date,
    required this.routeFrom,
    required this.routeTo,
    required this.weight,
    required this.units,
    required this.itemDetails,
    required this.transporterName,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BrokerDocumentEntity &&
        other.id == id &&
        other.orderId == orderId &&
        other.date == date &&
        other.routeFrom == routeFrom &&
        other.routeTo == routeTo &&
        other.weight == weight &&
        other.units == units &&
        other.itemDetails == itemDetails &&
        other.transporterName == transporterName;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        orderId.hashCode ^
        date.hashCode ^
        routeFrom.hashCode ^
        routeTo.hashCode ^
        weight.hashCode ^
        units.hashCode ^
        itemDetails.hashCode ^
        transporterName.hashCode;
  }
}
