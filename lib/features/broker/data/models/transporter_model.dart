import '../../domain/entities/transporter_entity.dart';

class TransporterModel extends TransporterEntity {
  const TransporterModel({
    required super.id,
    required super.name,
    required super.vehicleDetails,
    required super.rating,
    super.isSelected,
  });

  factory TransporterModel.fromJson(Map<String, dynamic> json) {
    return TransporterModel(
      id: json['id'],
      name: json['name'],
      vehicleDetails: json['vehicleDetails'],
      rating: json['rating'].toDouble(),
      isSelected: json['isSelected'] ?? false,
    );
  }
}
