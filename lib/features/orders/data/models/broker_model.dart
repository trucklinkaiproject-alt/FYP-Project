import '../../domain/entities/broker_entity.dart';

class BrokerModel extends BrokerEntity {
  const BrokerModel({
    required String id,
    required String name,
    required double rating,
    required int reviews,
    required String deliveryTime,
    required double price,
    String logoUrl = '',
  }) : super(
         id: id,
         name: name,
         rating: rating,
         reviews: reviews,
         deliveryTime: deliveryTime,
         price: price,
         logoUrl: logoUrl,
       );

  factory BrokerModel.fromJson(Map<String, dynamic> json) {
    return BrokerModel(
      id: json['id'],
      name: json['name'],
      rating: json['rating'],
      reviews: json['reviews'],
      deliveryTime: json['deliveryTime'],
      price: json['price'],
      logoUrl: json['logoUrl'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'rating': rating,
      'reviews': reviews,
      'deliveryTime': deliveryTime,
      'price': price,
      'logoUrl': logoUrl,
    };
  }
}
