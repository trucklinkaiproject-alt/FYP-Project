class BrokerOrderEntity {
  final String id;
  final String routeFrom;
  final String routeTo;
  final String transporterName;
  final String status;
  final String date;

  const BrokerOrderEntity({
    required this.id,
    required this.routeFrom,
    required this.routeTo,
    required this.transporterName,
    required this.status,
    required this.date,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BrokerOrderEntity &&
        other.id == id &&
        other.routeFrom == routeFrom &&
        other.routeTo == routeTo &&
        other.transporterName == transporterName &&
        other.status == status &&
        other.date == date;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        routeFrom.hashCode ^
        routeTo.hashCode ^
        transporterName.hashCode ^
        status.hashCode ^
        date.hashCode;
  }
}
