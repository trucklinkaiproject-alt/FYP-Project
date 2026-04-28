import '../../domain/entities/broker_request_entity.dart';
import '../../domain/entities/broker_order_entity.dart';
import '../../domain/entities/transporter_entity.dart';
import '../../domain/entities/broker_document_entity.dart';
import '../../domain/entities/broker_dashboard_data_entity.dart';
import '../../domain/repositories/broker_repository.dart';

import '../models/broker_request_model.dart';
import '../models/broker_order_model.dart';
import '../models/transporter_model.dart';
import '../models/broker_document_model.dart';
import '../models/broker_dashboard_data_model.dart';

class MockBrokerRepositoryImpl implements BrokerRepository {
  final List<BrokerRequestEntity> _mockRequests = [
    const BrokerRequestModel(
      id: 'REQ12345',
      customerName: 'John Doe',
      date: '12 May 2024, 10:00 AM',
      routeFrom: 'Delhi, Delhi',
      routeTo: 'Mumbai, Maharashtra',
      itemDetails: 'Electronics',
      weight: '120kg',
      units: 5,
      additionalNotes: 'Handle with care',
      status: 'New',
    ),
    const BrokerRequestModel(
      id: 'REQ12344',
      customerName: 'Alice Smith',
      date: '11 May 2024',
      routeFrom: 'Pune',
      routeTo: 'Jaipur',
      itemDetails: 'Furniture',
      weight: '70kgs',
      units: 2,
      additionalNotes: 'Fragile',
      status: 'New',
    ),
    const BrokerRequestModel(
      id: 'REQ12345', // Kept duplicate ID according to mock UI visual or just unique
      customerName: 'Corp XYZ',
      date: '11 May 2024',
      routeFrom: 'Kolkata',
      routeTo: 'Lucknow',
      itemDetails: 'Machinery',
      weight: '150kgs',
      units: 1,
      additionalNotes: '',
      status: 'New',
    ),
  ];

  final List<TransporterEntity> _mockTransporters = [
    const TransporterModel(
      id: 'T1',
      name: 'Shree Transport',
      vehicleDetails: 'Truck • MH12 AB 1234',
      rating: 4.6,
    ),
    const TransporterModel(
      id: 'T2',
      name: 'Fast Cargo Movers',
      vehicleDetails: 'Truck • MH14 CD 5678',
      rating: 4.4,
    ),
    const TransporterModel(
      id: 'T3',
      name: 'Reliable Logistics',
      vehicleDetails: 'Truck • GJ05 EF 0102',
      rating: 4.5,
    ),
    const TransporterModel(
      id: 'T4',
      name: 'Jai Hanuman Transport',
      vehicleDetails: 'Truck • RJ14 GH 3506',
      rating: 4.3,
    ),
  ];

  final List<BrokerOrderEntity> _mockOrders = [
    const BrokerOrderModel(
      id: 'ORD12345',
      routeFrom: 'Delhi',
      routeTo: 'Mumbai',
      transporterName: 'Shree Transport',
      status: 'In Transit',
      date: '12 May 2024',
    ),
    const BrokerOrderModel(
      id: 'ORD12344',
      routeFrom: 'Pune',
      routeTo: 'Jaipur',
      transporterName: 'Fast Cargo Movers',
      status: 'In Transit',
      date: '11 May 2024',
    ),
    const BrokerOrderModel(
      id: 'ORD12343',
      routeFrom: 'Kolkata',
      routeTo: 'Lucknow',
      transporterName: 'Reliable Logistics',
      status: 'Out for Delivery',
      date: '10 May 2024',
    ),
    const BrokerOrderModel(
      id: 'ORD12342',
      routeFrom: 'Ahmedabad',
      routeTo: 'Indore',
      transporterName: 'Jai Hanuman Transport',
      status: 'Delivered',
      date: '09 May 2024',
    ),
  ];

  @override
  Future<BrokerDashboardDataEntity> getDashboardData() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return const BrokerDashboardDataModel(
      newRequestsCount: 18,
      activeOrdersCount: 24,
      completedOrdersCount: 56,
    );
  }

  @override
  Future<List<BrokerRequestEntity>> getRequests() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.of(_mockRequests);
  }

  @override
  Future<void> submitQuote(String requestId, double price) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Implementation mock logic changes status
  }

  @override
  Future<List<TransporterEntity>> getTransporters(String requestId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.of(_mockTransporters);
  }

  @override
  Future<void> assignTransport(String requestId, String transporterId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // implementation mock logic
  }

  @override
  Future<List<BrokerOrderEntity>> getOrders() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.of(_mockOrders);
  }

  @override
  Future<BrokerDocumentEntity> getDocument(String orderId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return const BrokerDocumentModel(
      id: 'BLTY12456',
      orderId: 'ORD12345',
      date: '12 May 2024',
      routeFrom: 'Mumbai, Maharashtra',
      routeTo: 'Delhi',
      weight: '150kgs',
      units: 5,
      itemDetails: 'Electronics',
      transporterName: 'Shree Transport',
    );
  }
}
