import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../widgets/transporter_widgets.dart';
import '../../data/models/transporter_models.dart';

class TransporterDashboardPage extends StatefulWidget {
  const TransporterDashboardPage({Key? key}) : super(key: key);

  @override
  State<TransporterDashboardPage> createState() => _TransporterDashboardPageState();
}

class _TransporterDashboardPageState extends State<TransporterDashboardPage> {
  int _currentIndex = 0;

  final List<DeliveryOrder> mockOrders = [
    DeliveryOrder(
      id: 'ORD12345',
      route: 'Delhi → Mumbai',
      date: DateTime(2024, 5, 12),
      status: OrderStatus.inTransit,
      pickup: LocationInfo(title: 'Delhi, Delhi', address: '', dateTime: DateTime(2024, 5, 12, 9, 0)),
      drop: LocationInfo(title: 'Mumbai, Maharashtra', address: '', dateTime: DateTime(2024, 5, 13, 9, 0)),
      itemDetails: 'Electronics, 120kg / 5 Units\nHandle with care',
      customer: const Customer(name: 'John Doe', phone: '+91 9876543210'),
    ),
    DeliveryOrder(
      id: 'ORD12344',
      route: 'Pune → Jalgaon',
      date: DateTime(2024, 5, 13),
      status: OrderStatus.outForDelivery,
      pickup: LocationInfo(title: 'Pune, Maharashtra', address: '', dateTime: DateTime(2024, 5, 13, 8, 0)),
      drop: LocationInfo(title: 'Jalgaon, Maharashtra', address: '', dateTime: DateTime(2024, 5, 14, 10, 0)),
      itemDetails: 'Furniture, 200kg',
      customer: const Customer(name: 'Jane Smith', phone: '+91 9876543211'),
    ),
    DeliveryOrder(
      id: 'ORD12343',
      route: 'Kolkata → Lucknow',
      date: DateTime(2024, 5, 11),
      status: OrderStatus.inTransit,
      pickup: LocationInfo(title: 'Kolkata, WB', address: '', dateTime: DateTime(2024, 5, 11, 7, 0)),
      drop: LocationInfo(title: 'Lucknow, UP', address: '', dateTime: DateTime(2024, 5, 12, 18, 0)),
      itemDetails: 'Medical Supplies, 50kg',
      customer: const Customer(name: 'Hospital Inc', phone: '+91 9876543212'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Hello, Kamiii 👋',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: SummaryStatCard(
                      count: '3',
                      label: 'In Transit',
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SummaryStatCard(
                      count: '2',
                      label: 'Out For Delivery',
                      color: const Color(0xFFFFF9F0), 
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: SummaryStatCard(
                      count: '5',
                      label: 'Delivered',
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Today's Deliveries",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'View All',
                      style: TextStyle(color: AppColors.tertiaryGreen),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: mockOrders.length,
                itemBuilder: (context, index) {
                  return DeliveryOrderCard(
                    order: mockOrders[index],
                    onTap: () {
                      Navigator.pushNamed(
                        context, 
                        AppRouter.transporterOrderDetail,
                        arguments: mockOrders[index],
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: TransporterBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
          if (index == 3) {
            Navigator.pushNamed(context, AppRouter.transporterNotifications);
            setState(() { _currentIndex = 0; }); // Reset since it's a push on top
          } else if (index == 4) {
            Navigator.pushNamed(context, AppRouter.transporterProfile);
            setState(() { _currentIndex = 0; }); // Reset
          }
        },
      ),
    );
  }
}
