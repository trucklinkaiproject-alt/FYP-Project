import '../entities/broker_entity.dart';
import '../repositories/order_repository.dart';

class GetBrokers {
  final OrderRepository repository;

  GetBrokers(this.repository);

  Future<List<BrokerEntity>> call() async {
    return await repository.getBrokers();
  }
}
