import '../entities/broker_order_entity.dart';
import '../repositories/broker_repository.dart';

class GetBrokerOrders {
  final BrokerRepository repository;

  GetBrokerOrders(this.repository);

  Future<List<BrokerOrderEntity>> call() async {
    return await repository.getOrders();
  }
}
