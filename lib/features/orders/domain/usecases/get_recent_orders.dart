import '../entities/order_entity.dart';
import '../repositories/order_repository.dart';

class GetRecentOrders {
  final OrderRepository repository;

  GetRecentOrders(this.repository);

  Future<List<OrderEntity>> call() async {
    return await repository.getRecentOrders();
  }
}
