import '../entities/broker_request_entity.dart';
import '../repositories/broker_repository.dart';

class GetRequests {
  final BrokerRepository repository;

  GetRequests(this.repository);

  Future<List<BrokerRequestEntity>> call() async {
    return await repository.getRequests();
  }
}
