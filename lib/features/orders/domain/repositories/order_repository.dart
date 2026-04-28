import '../entities/order_entity.dart';
import '../entities/broker_entity.dart';

abstract class OrderRepository {
  Future<List<OrderEntity>> getRecentOrders();
  Future<List<BrokerEntity>> getBrokers();
  Future<void> createOrder(OrderEntity order);
}
