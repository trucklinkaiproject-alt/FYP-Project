import 'package:flutter/material.dart';

enum OrderStatus {
  assigned,
  pickedUp,
  inTransit,
  outForDelivery,
  delivered
}

class LocationInfo {
  final String title;
  final String address;
  final DateTime dateTime;

  const LocationInfo({
    required this.title,
    required this.address,
    required this.dateTime,
  });
}

class Customer {
  final String name;
  final String phone;

  const Customer({
    required this.name,
    required this.phone,
  });
}

class DeliveryOrder {
  final String id;
  final String route;
  final DateTime date;
  final OrderStatus status;
  final LocationInfo pickup;
  final LocationInfo drop;
  final String itemDetails;
  final Customer customer;

  const DeliveryOrder({
    required this.id,
    required this.route,
    required this.date,
    required this.status,
    required this.pickup,
    required this.drop,
    required this.itemDetails,
    required this.customer,
  });
}

class Driver {
  final String id;
  final String name;
  final String phone;
  final String avatarUrl;

  const Driver({
    required this.id,
    required this.name,
    required this.phone,
    required this.avatarUrl,
  });
}

class NotificationItem {
  final String id;
  final String message;
  final String time;
  final bool isUnread;

  const NotificationItem({
    required this.id,
    required this.message,
    required this.time,
    this.isUnread = true,
  });
}
