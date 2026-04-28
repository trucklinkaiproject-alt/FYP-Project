import 'package:equatable/equatable.dart';

class OrderEntity extends Equatable {
  final String id;
  final String pickupLocation;
  final String dropLocation;
  final String date;
  final String status;

  const OrderEntity({
    required this.id,
    required this.pickupLocation,
    required this.dropLocation,
    required this.date,
    required this.status,
  });

  @override
  List<Object?> get props => [id, pickupLocation, dropLocation, date, status];
}
