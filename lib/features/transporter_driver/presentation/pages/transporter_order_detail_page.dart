import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../widgets/transporter_widgets.dart';
import '../../data/models/transporter_models.dart';

class TransporterOrderDetailPage extends StatelessWidget {
  final DeliveryOrder order;

  const TransporterOrderDetailPage({Key? key, required this.order}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Order Detail',
          style: TextStyle(color: Colors.black87, fontSize: 18),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black87),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    order.id,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  StatusBadge(status: order.status),
                ],
              ),
              const SizedBox(height: 32),
              
              const Text('Pickup', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              LocationRow(location: order.pickup, isPickup: true),
              
              Padding(
                padding: const EdgeInsets.only(left: 10, top: 4, bottom: 4),
                child: Container(
                  width: 2,
                  height: 30,
                  color: Colors.grey.shade300,
                ),
              ),
              
              const Text('Drop', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              LocationRow(location: order.drop, isPickup: false),
              
              const SizedBox(height: 32),
              const Text('Item', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.inventory_2_outlined, color: AppColors.tertiaryGreen, size: 20),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      order.itemDetails,
                      style: const TextStyle(color: AppColors.textSecondary, height: 1.5),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 32),
              const Text('Customer', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              CustomerInfoCard(customer: order.customer),
              
              const SizedBox(height: 48),
              PrimaryButton(
                text: 'View Route',
                onPressed: () {
                  Navigator.pushNamed(
                    context, 
                    AppRouter.transporterUpdateStatus,
                    arguments: order,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
