import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/transporter_widgets.dart';
import '../../data/models/transporter_models.dart';

class TransporterNotificationsPage extends StatefulWidget {
  const TransporterNotificationsPage({Key? key}) : super(key: key);

  @override
  State<TransporterNotificationsPage> createState() => _TransporterNotificationsPageState();
}

class _TransporterNotificationsPageState extends State<TransporterNotificationsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  final List<NotificationItem> allNotifications = [
    const NotificationItem(
      id: '1',
      message: 'Your order ORD12345 is in transit.',
      time: '2 min ago',
      isUnread: true,
    ),
    const NotificationItem(
      id: '2',
      message: 'Broker SpeedX Logistics accepted your request.',
      time: '1 hour ago',
      isUnread: true,
    ),
    const NotificationItem(
      id: '3',
      message: 'Your order ORD12344 has been delivered.',
      time: '3 hours ago',
      isUnread: false,
    ),
    const NotificationItem(
      id: '4',
      message: 'New quote received for ORD12345.',
      time: '1 day ago',
      isUnread: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this, initialIndex: 1); // Unread is active in design
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications',
          style: TextStyle(color: Colors.black87, fontSize: 18),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primaryBlue,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.primaryBlue,
          tabs: const [
            Tab(text: 'All'),
            Tab(text: 'Unread'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildNotificationList(allNotifications),
          _buildNotificationList(allNotifications.where((n) => n.isUnread).toList()),
        ],
      ),
    );
  }

  Widget _buildNotificationList(List<NotificationItem> items) {
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: items.length,
      itemBuilder: (context, index) {
        return NotificationCard(item: items[index]);
      },
    );
  }
}
