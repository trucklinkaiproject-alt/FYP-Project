import '../entities/broker_dashboard_data_entity.dart';
import '../repositories/broker_repository.dart';

class GetDashboardData {
  final BrokerRepository repository;

  GetDashboardData(this.repository);

  Future<BrokerDashboardDataEntity> call() async {
    return await repository.getDashboardData();
  }
}
