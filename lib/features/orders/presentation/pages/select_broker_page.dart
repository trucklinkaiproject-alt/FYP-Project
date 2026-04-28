import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/router/app_router.dart';
import '../cubit/order_cubit.dart';
import '../cubit/order_state.dart';
import '../widgets/broker_card.dart';

class SelectBrokerPage extends StatefulWidget {
  const SelectBrokerPage({Key? key}) : super(key: key);

  @override
  State<SelectBrokerPage> createState() => _SelectBrokerPageState();
}

class _SelectBrokerPageState extends State<SelectBrokerPage> {
  @override
  void initState() {
    super.initState();
    context.read<OrderCubit>().fetchBrokers();
  }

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
        title: const Text('Select Best Broker', style: AppTextStyles.heading3),
        centerTitle: true,
        actions: const [
          Icon(Icons.chevron_right, color: AppColors.textPrimary),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Compare quotes and choose\nthe best one',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            BlocBuilder<OrderCubit, OrderState>(
              builder: (context, state) {
                if (state is OrderLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is BrokerLoaded) {
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: state.brokers.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      return BrokerCard(
                        broker: state.brokers[index],
                        onTap: () {
                          // Mocking order creation step then go to tracking
                          Navigator.pushReplacementNamed(
                            context,
                            AppRouter.orderTracking,
                            arguments: 'ORD12345',
                          );
                        },
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            const SizedBox(height: 32),
            Center(
              child: TextButton(
                onPressed: () {},
                child: const Text(
                  'View More Brokers',
                  style: TextStyle(
                    color: AppColors.primaryBlue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
