import 'package:equatable/equatable.dart';

class BrokerEntity extends Equatable {
  final String id;
  final String name;
  final double rating;
  final int reviews;
  final String deliveryTime;
  final double price;
  final String logoUrl; // placeholder for asset or url

  const BrokerEntity({
    required this.id,
    required this.name,
    required this.rating,
    required this.reviews,
    required this.deliveryTime,
    required this.price,
    this.logoUrl = '',
  });

  @override
  List<Object?> get props => [
    id,
    name,
    rating,
    reviews,
    deliveryTime,
    price,
    logoUrl,
  ];
}
