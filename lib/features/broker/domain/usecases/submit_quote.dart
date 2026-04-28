import '../repositories/broker_repository.dart';

class SubmitQuote {
  final BrokerRepository repository;

  SubmitQuote(this.repository);

  Future<void> call(String requestId, double price) async {
    return await repository.submitQuote(requestId, price);
  }
}
