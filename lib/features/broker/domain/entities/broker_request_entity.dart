class BrokerRequestEntity {
  final String id;
  final String customerName;
  final String date;
  final String routeFrom;
  final String routeTo;
  final String itemDetails;
  final String weight;
  final int units;
  final String additionalNotes;
  final String status;

  const BrokerRequestEntity({
    required this.id,
    required this.customerName,
    required this.date,
    required this.routeFrom,
    required this.routeTo,
    required this.itemDetails,
    required this.weight,
    required this.units,
    required this.additionalNotes,
    required this.status,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BrokerRequestEntity &&
        other.id == id &&
        other.customerName == customerName &&
        other.date == date &&
        other.routeFrom == routeFrom &&
        other.routeTo == routeTo &&
        other.itemDetails == itemDetails &&
        other.weight == weight &&
        other.units == units &&
        other.additionalNotes == additionalNotes &&
        other.status == status;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        customerName.hashCode ^
        date.hashCode ^
        routeFrom.hashCode ^
        routeTo.hashCode ^
        itemDetails.hashCode ^
        weight.hashCode ^
        units.hashCode ^
        additionalNotes.hashCode ^
        status.hashCode;
  }
}
