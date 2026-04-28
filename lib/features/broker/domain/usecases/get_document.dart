import '../entities/broker_document_entity.dart';
import '../repositories/broker_repository.dart';

class GetDocument {
  final BrokerRepository repository;

  GetDocument(this.repository);

  Future<BrokerDocumentEntity> call(String orderId) async {
    return await repository.getDocument(orderId);
  }
}
