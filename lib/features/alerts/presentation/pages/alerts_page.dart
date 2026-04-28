import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/bottom_nav_bar.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Mock Alerts
    final List<Map<String, dynamic>> alerts = [
      {
        'title': 'Shipment Delivered',
        'desc': 'Order ORD12344 has been safely delivered to Bengaluru.',
        'time': '2 hrs ago',
        'icon': Icons.check_circle,
        'color': AppColors.statusDeliveredText,
      },
      {
        'title': 'Broker Assigned',
        'desc': 'SpeedX Logistics accepted your order ORD12345.',
        'time': '5 hrs ago',
        'icon': Icons.local_shipping,
        'color': AppColors.primaryBlue,
      },
      {
        'title': 'Action Required',
        'desc': 'Please confirm the pickup for ORD12343 in Kolkata.',
        'time': '1 day ago',
        'icon': Icons.warning,
        'color': AppColors.statusPendingText,
      },
      {
        'title': 'Promotional Offer',
        'desc': 'Get 10% off your next shipment with code TRUCK10.',
        'time': '2 days ago',
        'icon': Icons.local_offer,
        'color': AppColors.secondaryPurple,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false, // handled by bottom nav
        title: const Text('Notifications', style: AppTextStyles.heading2),
        centerTitle: false,
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Clear All',
              style: TextStyle(color: AppColors.primaryBlue),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: alerts.length,
        separatorBuilder: (context, index) =>
            const Divider(height: 1, color: AppColors.border),
        itemBuilder: (context, index) {
          final alert = alerts[index];
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
            leading: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (alert['color'] as Color).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                alert['icon'] as IconData,
                color: alert['color'] as Color,
              ),
            ),
            title: Text(
              alert['title'],
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(
                  alert['desc'],
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  alert['time'],
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
            onTap: () {},
          );
        },
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 3,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, AppRouter.dashboard);
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, AppRouter.orderHistory);
          } else if (index == 2) {
            Navigator.pushNamed(context, AppRouter.createOrder);
          } else if (index == 4) {
            Navigator.pushReplacementNamed(context, AppRouter.profile);
          }
        },
      ),
    );
  }
}
