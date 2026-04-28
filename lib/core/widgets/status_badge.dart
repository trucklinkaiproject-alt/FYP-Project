import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

enum OrderStatus { pending, inTransit, delivered, cancelled }

class StatusBadge extends StatelessWidget {
  final OrderStatus status;

  const StatusBadge({Key? key, required this.status}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;
    String label;

    switch (status) {
      case OrderStatus.pending:
        backgroundColor = AppColors.statusPending;
        textColor = AppColors.statusPendingText;
        label = 'Pending';
        break;
      case OrderStatus.inTransit:
        backgroundColor = AppColors.statusInTransit;
        textColor = AppColors.statusInTransitText;
        label = 'In Transit';
        break;
      case OrderStatus.delivered:
        backgroundColor = AppColors.statusDelivered;
        textColor = AppColors.statusDeliveredText;
        label = 'Delivered';
        break;
      case OrderStatus.cancelled:
        backgroundColor = AppColors.statusCancelled;
        textColor = AppColors.statusCancelledText;
        label = 'Cancelled';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
