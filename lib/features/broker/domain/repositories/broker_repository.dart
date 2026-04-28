import '../entities/broker_request_entity.dart';
import '../entities/broker_order_entity.dart';
import '../entities/transporter_entity.dart';
import '../entities/broker_document_entity.dart';
import '../entities/broker_dashboard_data_entity.dart';

abstract class BrokerRepository {
  Future<BrokerDashboardDataEntity> getDashboardData();
  Future<List<BrokerRequestEntity>> getRequests();
  Future<void> submitQuote(String requestId, double price);
  Future<List<TransporterEntity>> getTransporters(String requestId);
  Future<void> assignTransport(String requestId, String transporterId);
  Future<List<BrokerOrderEntity>> getOrders();
  Future<BrokerDocumentEntity> getDocument(String orderId);
}
