class TransporterEntity {
  final String id;
  final String name;
  final String vehicleDetails;
  final double rating;
  final bool isSelected; // Helpful for UI radio ticks

  const TransporterEntity({
    required this.id,
    required this.name,
    required this.vehicleDetails,
    required this.rating,
    this.isSelected = false,
  });

  TransporterEntity copyWith({
    String? id,
    String? name,
    String? vehicleDetails,
    double? rating,
    bool? isSelected,
  }) {
    return TransporterEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      vehicleDetails: vehicleDetails ?? this.vehicleDetails,
      rating: rating ?? this.rating,
      isSelected: isSelected ?? this.isSelected,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TransporterEntity &&
        other.id == id &&
        other.name == name &&
        other.vehicleDetails == vehicleDetails &&
        other.rating == rating &&
        other.isSelected == isSelected;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        vehicleDetails.hashCode ^
        rating.hashCode ^
        isSelected.hashCode;
  }
}
