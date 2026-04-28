import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../../broker/domain/entities/broker_request_entity.dart';
import '../cubit/broker_request_cubit.dart';
import '../cubit/broker_request_state.dart';

class RequestDetailPage extends StatefulWidget {
  final BrokerRequestEntity request;
  const RequestDetailPage({Key? key, required this.request}) : super(key: key);

  @override
  State<RequestDetailPage> createState() => _RequestDetailPageState();
}

class _RequestDetailPageState extends State<RequestDetailPage> {
  final TextEditingController _quoteController = TextEditingController(text: '12500');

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
        title: const Text('Request Details', style: AppTextStyles.heading3),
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
            Text(widget.request.id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 4),
            Text(widget.request.date, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            const SizedBox(height: 32),
            const Text('Customer Information', style: TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.account_circle, color: AppColors.secondaryPurple, size: 28),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.request.customerName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    const Text('+91 9876543210', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            const Text('Route', style: TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.circle, size: 12, color: AppColors.secondaryPurple),
                const SizedBox(width: 8),
                Expanded(child: Text('${widget.request.routeFrom}  →  ${widget.request.routeTo}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
              ],
            ),
            const SizedBox(height: 32),
            const Text('Item Details', style: TextStyle(color: AppColors.textSecondary, fontSize: 13, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.inventory_2, color: AppColors.secondaryPurple, size: 18),
                const SizedBox(width: 12),
                Text('${widget.request.itemDetails}, ${widget.request.weight}, ${widget.request.units} Units', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 8),
            if (widget.request.additionalNotes.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Text(widget.request.additionalNotes, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ),
            const SizedBox(height: 40),
            const Text('Your Quote (₹)', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(8),
              ),
              child: TextField(
                controller: _quoteController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(border: InputBorder.none),
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            const SizedBox(height: 40),
            BlocConsumer<BrokerRequestCubit, BrokerRequestState>(
              listener: (context, state) {
                if (state is BrokerQuoteSubmitted) {
                   Navigator.pushReplacementNamed(context, '/assign-transport', arguments: widget.request.id);
                }
              },
              builder: (context, state) {
                if (state is BrokerRequestLoading) {
                   return const Center(child: CircularProgressIndicator());
                }
                return PrimaryButton(
                  text: 'Submit Quote',
                  backgroundColor: AppColors.secondaryPurple,
                  onPressed: () {
                    final price = double.tryParse(_quoteController.text) ?? 0;
                    context.read<BrokerRequestCubit>().sendQuote(widget.request.id, price);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
