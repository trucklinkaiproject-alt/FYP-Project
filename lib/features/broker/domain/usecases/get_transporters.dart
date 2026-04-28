import '../entities/transporter_entity.dart';
import '../repositories/broker_repository.dart';

class GetTransporters {
  final BrokerRepository repository;

  GetTransporters(this.repository);

  Future<List<TransporterEntity>> call(String requestId) async {
    return await repository.getTransporters(requestId);
  }
}
