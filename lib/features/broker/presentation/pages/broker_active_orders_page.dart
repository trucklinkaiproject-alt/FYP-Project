import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/app_card.dart';
import '../cubit/broker_order_cubit.dart';
import '../cubit/broker_order_state.dart';
import '../widgets/broker_bottom_nav_bar.dart';

class BrokerActiveOrdersPage extends StatefulWidget {
  const BrokerActiveOrdersPage({Key? key}) : super(key: key);

  @override
  State<BrokerActiveOrdersPage> createState() => _BrokerActiveOrdersPageState();
}

class _BrokerActiveOrdersPageState extends State<BrokerActiveOrdersPage> {
  int _selectedTabIndex = 0;
  final List<String> _tabs = ['All', 'In Transit', 'Out for Delivery'];

  @override
  void initState() {
    super.initState();
    context.read<BrokerOrderCubit>().loadOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false, // via bottom nav
        title: const Text('Active Orders', style: AppTextStyles.heading2),
        centerTitle: false,
        actions: const [
          Icon(Icons.search, color: AppColors.textPrimary),
          SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          // Tabs
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: List.generate(_tabs.length, (index) {
                final isSelected = _selectedTabIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedTabIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.secondaryPurple : Colors.transparent,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      _tabs[index],
                      style: TextStyle(
                        color: isSelected ? Colors.white : AppColors.textSecondary,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 24),
          // Orders List
          Expanded(
            child: BlocBuilder<BrokerOrderCubit, BrokerOrderState>(
              builder: (context, state) {
                if (state is BrokerOrderLoading) {
                   return const Center(child: CircularProgressIndicator());
                } else if (state is BrokerOrderLoaded) {
                   return ListView.separated(
                     padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                     itemCount: state.orders.length,
                     separatorBuilder: (context, index) => const Divider(color: AppColors.border),
                     itemBuilder: (context, index) {
                       final order = state.orders[index];
                       return ListTile(
                         contentPadding: EdgeInsets.zero,
                         onTap: () {
                           Navigator.pushNamed(context, '/broker-document-detail', arguments: order.id);
                         },
                         title: Text(order.id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                         subtitle: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             const SizedBox(height: 4),
                             Text('${order.routeFrom} → ${order.routeTo}', style: const TextStyle(fontSize: 12, color: AppColors.textPrimary)),
                             const SizedBox(height: 2),
                             Text(order.transporterName, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                           ],
                         ),
                         trailing: Text(
                           order.status,
                           style: TextStyle(
                             color: order.status == 'Delivered' ? AppColors.statusDeliveredText : AppColors.secondaryPurple,
                             fontWeight: FontWeight.bold,
                             fontSize: 12,
                           ),
                         ),
                       );
                     },
                   );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BrokerBottomNavBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
             Navigator.pushReplacementNamed(context, '/broker-dashboard');
          } else if (index == 2) {
             Navigator.pushReplacementNamed(context, '/broker-documents'); // Direct access later if built
          } else if (index == 3) {
             Navigator.pushReplacementNamed(context, '/profile');
          }
        },
      ),
    );
  }
}
