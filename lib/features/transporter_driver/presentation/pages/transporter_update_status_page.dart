import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../widgets/transporter_widgets.dart';
import '../../data/models/transporter_models.dart';

class TransporterUpdateStatusPage extends StatefulWidget {
  final DeliveryOrder order;

  const TransporterUpdateStatusPage({Key? key, required this.order}) : super(key: key);

  @override
  State<TransporterUpdateStatusPage> createState() => _TransporterUpdateStatusPageState();
}

class _TransporterUpdateStatusPageState extends State<TransporterUpdateStatusPage> {
  late OrderStatus currentStatus;

  @override
  void initState() {
    super.initState();
    currentStatus = widget.order.status;
  }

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
          'Update Status',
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
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.order.id,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 32),
              
              Expanded(
                child: ListView(
                  children: [
                    TimelineStatusStep(
                      title: 'Assigned',
                      subtitle: '11 May 2024, 08:00 AM',
                      isCompleted: _isCompleted(OrderStatus.assigned),
                    ),
                    TimelineStatusStep(
                      title: 'Picked Up',
                      subtitle: '12 May 2024, 10:00 AM',
                      isCompleted: _isCompleted(OrderStatus.pickedUp),
                    ),
                    TimelineStatusStep(
                      title: 'In Transit',
                      subtitle: '13 May 2024, 10:30 AM',
                      isCompleted: _isCompleted(OrderStatus.inTransit),
                    ),
                    TimelineStatusStep(
                      title: 'Out for Delivery',
                      isCompleted: _isCompleted(OrderStatus.outForDelivery),
                    ),
                    TimelineStatusStep(
                      title: 'Delivered',
                      isCompleted: _isCompleted(OrderStatus.delivered),
                      isLast: true,
                    ),
                  ],
                ),
              ),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (currentStatus != OrderStatus.delivered) {
                      setState(() {
                        currentStatus = OrderStatus.values[currentStatus.index + 1];
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Status updated!')),
                      );
                    }
                  },
                  icon: const Icon(Icons.add_box_outlined, color: Colors.white),
                  label: const Text(
                    'Update Status',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.tertiaryGreen,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  bool _isCompleted(OrderStatus status) {
    return currentStatus.index >= status.index;
  }
}
