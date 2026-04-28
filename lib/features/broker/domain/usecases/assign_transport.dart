import '../repositories/broker_repository.dart';

class AssignTransport {
  final BrokerRepository repository;

  AssignTransport(this.repository);

  Future<void> call(String requestId, String transporterId) async {
    return await repository.assignTransport(requestId, transporterId);
  }
}
