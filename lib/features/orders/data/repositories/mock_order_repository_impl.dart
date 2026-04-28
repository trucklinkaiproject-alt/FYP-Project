import '../../domain/entities/order_entity.dart';
import '../../domain/entities/broker_entity.dart';
import '../../domain/repositories/order_repository.dart';
import '../models/order_model.dart';
import '../models/broker_model.dart';

class MockOrderRepositoryImpl implements OrderRepository {
  final List<OrderEntity> _mockOrders = [
    const OrderModel(
      id: 'ORD12345',
      pickupLocation: 'Delhi, India\nConnaught Place',
      dropLocation: 'Mumbai, India\nBandra Kurla Complex',
      date: '12 May 2024',
      status: 'In Transit',
    ),
    const OrderModel(
      id: 'ORD12344',
      pickupLocation: 'Pune',
      dropLocation: 'Bengaluru',
      date: '12 May 2024',
      status: 'Delivered',
    ),
    const OrderModel(
      id: 'ORD12343',
      pickupLocation: 'Kolkata',
      dropLocation: 'Hyderabad',
      date: 'Pending',
      status: 'Pending',
    ),
    const OrderModel(
      id: 'ORD12342',
      pickupLocation: 'Chennai',
      dropLocation: 'Indore',
      date: '05 May 2024',
      status: 'Cancelled',
    ),
  ];

  final List<BrokerEntity> _mockBrokers = [
    const BrokerModel(
      id: 'B1',
      name: 'SpeedX Logistics',
      rating: 4.8,
      reviews: 200,
      deliveryTime: '2-3 Days',
      price: 12500,
      logoUrl: 'assets/speedx.png',
    ),
    const BrokerModel(
      id: 'B2',
      name: 'Rapid Movers',
      rating: 4.6,
      reviews: 160,
      deliveryTime: '2-3 Days',
      price: 11000,
      logoUrl: 'assets/rapid.png',
    ),
    const BrokerModel(
      id: 'B3',
      name: 'SafeWay Brokers',
      rating: 4.5,
      reviews: 95,
      deliveryTime: '3-4 Days',
      price: 13200,
      logoUrl: 'assets/safeway.png',
    ),
    const BrokerModel(
      id: 'B4',
      name: 'QuickTrans',
      rating: 4.8,
      reviews: 48,
      deliveryTime: '4-5 Days',
      price: 11000,
      logoUrl: 'assets/quicktrans.png',
    ),
  ];

  @override
  Future<List<OrderEntity>> getRecentOrders() async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate network
    return _mockOrders;
  }

  @override
  Future<List<BrokerEntity>> getBrokers() async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate network
    return _mockBrokers;
  }

  @override
  Future<void> createOrder(OrderEntity order) async {
    await Future.delayed(const Duration(milliseconds: 800)); // Simulate network
    _mockOrders.insert(0, order);
  }
}
