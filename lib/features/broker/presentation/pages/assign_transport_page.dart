import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/primary_button.dart';
import '../cubit/broker_transport_cubit.dart';
import '../cubit/broker_transport_state.dart';

class AssignTransportPage extends StatefulWidget {
  final String requestId;
  const AssignTransportPage({Key? key, required this.requestId}) : super(key: key);

  @override
  State<AssignTransportPage> createState() => _AssignTransportPageState();
}

class _AssignTransportPageState extends State<AssignTransportPage> {
  @override
  void initState() {
    super.initState();
    context.read<BrokerTransportCubit>().loadTransporters(widget.requestId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Select Transport / Driver', style: AppTextStyles.heading3),
        centerTitle: true,
        actions: const [
          Icon(Icons.search, color: AppColors.textPrimary),
          SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search, color: AppColors.textSecondary),
                  hintText: 'Search transport or driver',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: BlocConsumer<BrokerTransportCubit, BrokerTransportState>(
                listener: (context, state) {
                   if (state is BrokerTransportAssigned) {
                      Navigator.pushReplacementNamed(context, '/broker-orders');
                   }
                },
                builder: (context, state) {
                  if (state is BrokerTransportLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is BrokerTransportLoaded) {
                    return ListView.separated(
                      itemCount: state.transporters.length,
                      separatorBuilder: (context, index) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final t = state.transporters[index];
                        final isSelected = t.isSelected;
                        return GestureDetector(
                          onTap: () {
                             context.read<BrokerTransportCubit>().selectTransporter(t.id);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.secondaryPurple.withOpacity(0.05) : Colors.white,
                              border: Border.all(color: isSelected ? AppColors.secondaryPurple : AppColors.border),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundColor: AppColors.secondaryPurple.withOpacity(0.1),
                                  child: const Icon(Icons.person, color: AppColors.secondaryPurple),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(t.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                      const SizedBox(height: 4),
                                      Text(t.vehicleDetails, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                                      const SizedBox(height: 2),
                                      Row(
                                        children: [
                                          const Icon(Icons.star, color: Colors.orange, size: 14),
                                          const SizedBox(width: 4),
                                          Text(t.rating.toString(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(
                                  isSelected ? Icons.check_circle : Icons.circle_outlined,
                                  color: isSelected ? AppColors.secondaryPurple : AppColors.border,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  } else if (state is BrokerTransportError) {
                     return Center(child: Text('Error: ${state.message}'));
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: BlocBuilder<BrokerTransportCubit, BrokerTransportState>(
                  builder: (context, state) {
                    bool enabled = false;
                    if (state is BrokerTransportLoaded && state.selectedTransporterId != null) {
                       enabled = true;
                    }
                    return PrimaryButton(
                      text: 'Assign',
                      backgroundColor: enabled ? AppColors.secondaryPurple : AppColors.secondaryPurple.withOpacity(0.5),
                      onPressed: () {
                         if (enabled) {
                           context.read<BrokerTransportCubit>().confirmAssignment(widget.requestId);
                         }
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
