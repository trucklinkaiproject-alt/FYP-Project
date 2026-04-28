import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/app_card.dart';
import '../cubit/broker_dashboard_cubit.dart';
import '../cubit/broker_dashboard_state.dart';
import '../cubit/broker_request_cubit.dart';
import '../cubit/broker_request_state.dart';
import '../widgets/broker_bottom_nav_bar.dart';

class BrokerDashboardPage extends StatefulWidget {
  const BrokerDashboardPage({Key? key}) : super(key: key);

  @override
  State<BrokerDashboardPage> createState() => _BrokerDashboardPageState();
}

class _BrokerDashboardPageState extends State<BrokerDashboardPage> {
  @override
  void initState() {
    super.initState();
    context.read<BrokerDashboardCubit>().loadDashboard();
    context.read<BrokerRequestCubit>().loadRequests();
  }

  Widget _buildSummaryCard(String count, String title, Color color, Color accentColor) {
    return Expanded(
      child: AppCard(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Text(
              count,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: accentColor,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome, Broker 👋',
              style: TextStyle(color: AppColors.secondaryPurple, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              'Here\'s what\'s happening today.',
              style: TextStyle(color: AppColors.secondaryPurple.withOpacity(0.5), fontSize: 12),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dashboard summary cards
            BlocBuilder<BrokerDashboardCubit, BrokerDashboardState>(
              builder: (context, state) {
                if (state is BrokerDashboardLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is BrokerDashboardLoaded) {
                  return Row(
                    children: [
                      _buildSummaryCard(state.data.newRequestsCount.toString(), 'New Requests', Colors.redAccent, Colors.redAccent),
                      const SizedBox(width: 8),
                      _buildSummaryCard(state.data.activeOrdersCount.toString(), 'Active Orders', AppColors.textPrimary, AppColors.textSecondary),
                      const SizedBox(width: 8),
                      _buildSummaryCard(state.data.completedOrdersCount.toString(), 'Completed', AppColors.textPrimary, AppColors.textSecondary),
                    ],
                  );
                }
                return const SizedBox(height: 100);
              },
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Incoming Requests', style: TextStyle(color: AppColors.secondaryPurple, fontWeight: FontWeight.bold, fontSize: 16)),
                TextButton(
                  onPressed: () {},
                  child: const Text('View All', style: TextStyle(color: AppColors.secondaryPurple)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            BlocBuilder<BrokerRequestCubit, BrokerRequestState>(
              builder: (context, state) {
                if (state is BrokerRequestLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is BrokerRequestLoaded) {
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.requests.length,
                    separatorBuilder: (context, index) => const Divider(color: AppColors.border),
                    itemBuilder: (context, index) {
                      final req = state.requests[index];
                      return ListTile(
                        onTap: () {
                          Navigator.pushNamed(context, AppRouter.brokerRequestDetail, arguments: req);
                        },
                        contentPadding: EdgeInsets.zero,
                        title: Text(req.id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                Text('${req.routeFrom.split(',')[0]} ', style: const TextStyle(fontSize: 12)),
                                const Icon(Icons.arrow_right_alt, size: 14, color: AppColors.textSecondary),
                                Text(' ${req.routeTo.split(',')[0]}', style: const TextStyle(fontSize: 12)),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text('${req.weight} • ${req.itemDetails}', style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                            Text(req.date, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                          ],
                        ),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.arrow_forward_ios, size: 14, color: AppColors.secondaryPurple),
                            const SizedBox(height: 4),
                            Text(req.status, style: const TextStyle(color: AppColors.secondaryPurple, fontWeight: FontWeight.bold, fontSize: 12)),
                          ],
                        ),
                      );
                    },
                  );
                } else if (state is BrokerRequestError) {
                  return Text('Error: ${state.message}');
                }
                return const SizedBox.shrink();
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BrokerBottomNavBar(
        currentIndex: 0,
        onTap: (index) {
           if (index == 1) {
             Navigator.pushReplacementNamed(context, '/broker-orders');
           } else if (index == 2) {
             Navigator.pushReplacementNamed(context, '/broker-documents');
           } else if (index == 3) {
             //Navigator.pushReplacementNamed(context, AppRouter.profile);
           }
        },
      ),
    );
  }
}
