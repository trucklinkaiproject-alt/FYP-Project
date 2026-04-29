import 'package:flutter/material.dart';
import '../../features/auth_role/presentation/pages/role_selection_page.dart';
import '../../features/orders/presentation/pages/dashboard_page.dart';
import '../../features/orders/presentation/pages/create_order_page.dart';
import '../../features/orders/presentation/pages/select_broker_page.dart';
import '../../features/orders/presentation/pages/order_tracking_page.dart';
import '../../features/orders/presentation/pages/order_history_page.dart';
import '../../features/alerts/presentation/pages/alerts_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';

import '../../features/broker/presentation/pages/broker_dashboard_page.dart';
import '../../features/broker/presentation/pages/request_detail_page.dart';
import '../../features/broker/domain/entities/broker_request_entity.dart';
import '../../features/broker/presentation/pages/assign_transport_page.dart';
import '../../features/broker/presentation/pages/broker_active_orders_page.dart';
import '../../features/broker/presentation/pages/document_page.dart';

// Transporter imports
import '../../features/transporter_driver/data/models/transporter_models.dart';
import '../../features/transporter_driver/presentation/pages/transporter_login_page.dart';
import '../../features/transporter_driver/presentation/pages/transporter_dashboard_page.dart';
import '../../features/transporter_driver/presentation/pages/transporter_order_detail_page.dart';
import '../../features/transporter_driver/presentation/pages/transporter_update_status_page.dart';
import '../../features/transporter_driver/presentation/pages/transporter_profile_page.dart';
import '../../features/transporter_driver/presentation/pages/transporter_notifications_page.dart';

class AppRouter {
  static const String roleSelection = '/';
  static const String dashboard = '/dashboard';
  static const String createOrder = '/create-order';
  static const String selectBroker = '/select-broker';
  static const String orderTracking = '/order-tracking';
  static const String orderHistory = '/order-history';
  static const String alerts = '/alerts';
  static const String profile = '/profile';
  
  static const String brokerDashboard = '/broker-dashboard';
  static const String brokerRequestDetail = '/broker-request-detail';
  static const String assignTransport = '/assign-transport';
  static const String brokerOrders = '/broker-orders';
  static const String brokerDocumentDetail = '/broker-document-detail';
  static const String brokerDocuments = '/broker-documents'; // Dummy placeholder

  static const String transporterLogin = '/transporter-login';
  static const String transporterDashboard = '/transporter-dashboard';
  static const String transporterOrderDetail = '/transporter-order-detail';
  static const String transporterUpdateStatus = '/transporter-update-status';
  static const String transporterProfile = '/transporter-profile';
  static const String transporterNotifications = '/transporter-notifications';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case roleSelection:
        return MaterialPageRoute(builder: (_) => const RoleSelectionPage());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardPage());
      case createOrder:
        return MaterialPageRoute(builder: (_) => const CreateOrderPage());
      case selectBroker:
        return MaterialPageRoute(builder: (_) => const SelectBrokerPage());
      case orderTracking:
        return MaterialPageRoute(
          builder: (_) =>
              OrderTrackingPage(orderId: settings.arguments as String? ?? ''),
        );
      case orderHistory:
        return MaterialPageRoute(builder: (_) => const OrderHistoryPage());
      case alerts:
        return MaterialPageRoute(builder: (_) => const AlertsPage());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfilePage());
      case brokerDashboard:
        return MaterialPageRoute(builder: (_) => const BrokerDashboardPage());
      case brokerRequestDetail:
        return MaterialPageRoute(builder: (_) => RequestDetailPage(request: settings.arguments as BrokerRequestEntity));
      case assignTransport:
        return MaterialPageRoute(builder: (_) => AssignTransportPage(requestId: settings.arguments as String));
      case brokerOrders:
        return MaterialPageRoute(builder: (_) => const BrokerActiveOrdersPage());
      case brokerDocumentDetail:
        return MaterialPageRoute(builder: (_) => DocumentPage(orderId: settings.arguments as String));
      case brokerDocuments:
         // For now reuse document page with dummy argument or a dummy list if needed. Let's just route back to dashboard for dummy documents
        return MaterialPageRoute(builder: (_) => const BrokerDashboardPage());
        
      case transporterLogin:
        return MaterialPageRoute(builder: (_) => const TransporterLoginPage());
      case transporterDashboard:
        return MaterialPageRoute(builder: (_) => const TransporterDashboardPage());
      case transporterOrderDetail:
        return MaterialPageRoute(
          builder: (_) => TransporterOrderDetailPage(order: settings.arguments as DeliveryOrder),
        );
      case transporterUpdateStatus:
        return MaterialPageRoute(
          builder: (_) => TransporterUpdateStatusPage(order: settings.arguments as DeliveryOrder),
        );
      case transporterProfile:
        return MaterialPageRoute(builder: (_) => const TransporterProfilePage());
      case transporterNotifications:
        return MaterialPageRoute(builder: (_) => const TransporterNotificationsPage());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}
