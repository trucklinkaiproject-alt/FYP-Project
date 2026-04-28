import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/app_card.dart';
import '../widgets/timeline_step.dart';

class OrderTrackingPage extends StatelessWidget {
  final String orderId;

  const OrderTrackingPage({Key? key, required this.orderId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.textPrimary,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Order Tracking', style: AppTextStyles.heading3),
        centerTitle: true,
        actions: const [
          Icon(Icons.search, color: AppColors.textPrimary),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Order ID: $orderId',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 32),
            // Timeline
            const TimelineStep(
              title: 'Pending',
              subtitle: '12 May 2024, 09:30 AM',
              isCompleted: true,
            ),
            const TimelineStep(
              title: 'Accepted by Broker',
              subtitle: '12 May 2024, 11:55 AM',
              isCompleted: true,
            ),
            const TimelineStep(
              title: 'In Transit',
              subtitle: '13 May 2024, 08:20 AM',
              isCompleted: true,
              isCurrent: true,
            ),
            const TimelineStep(title: 'Out for Delivery', subtitle: ''),
            const TimelineStep(title: 'Delivered', subtitle: '', isLast: true),
            const SizedBox(height: 48),
            // Current Location Card
            const Text(
              'Current Location',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
            const SizedBox(height: 8),
            AppCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              border: Border.all(color: AppColors.border),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Near Vadodara, Gujarat',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'View on Map',
                        style: TextStyle(
                          color: AppColors.primaryBlue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.phone,
                      color: AppColors.primaryBlue,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
