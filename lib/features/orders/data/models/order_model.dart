import '../../domain/entities/order_entity.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required String id,
    required String pickupLocation,
    required String dropLocation,
    required String date,
    required String status,
  }) : super(
         id: id,
         pickupLocation: pickupLocation,
         dropLocation: dropLocation,
         date: date,
         status: status,
       );

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      pickupLocation: json['pickupLocation'],
      dropLocation: json['dropLocation'],
      date: json['date'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'pickupLocation': pickupLocation,
      'dropLocation': dropLocation,
      'date': date,
      'status': status,
    };
  }
}
