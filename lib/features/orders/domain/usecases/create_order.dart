import '../entities/order_entity.dart';
import '../repositories/order_repository.dart';

class CreateOrder {
  final OrderRepository repository;

  CreateOrder(this.repository);

  Future<void> call(OrderEntity order) async {
    return await repository.createOrder(order);
  }
}
