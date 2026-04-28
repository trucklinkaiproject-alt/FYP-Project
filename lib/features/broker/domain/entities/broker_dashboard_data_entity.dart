class BrokerDashboardDataEntity {
  final int newRequestsCount;
  final int activeOrdersCount;
  final int completedOrdersCount;

  const BrokerDashboardDataEntity({
    required this.newRequestsCount,
    required this.activeOrdersCount,
    required this.completedOrdersCount,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BrokerDashboardDataEntity &&
        other.newRequestsCount == newRequestsCount &&
        other.activeOrdersCount == activeOrdersCount &&
        other.completedOrdersCount == completedOrdersCount;
  }

  @override
  int get hashCode {
    return newRequestsCount.hashCode ^
        activeOrdersCount.hashCode ^
        completedOrdersCount.hashCode;
  }
}
