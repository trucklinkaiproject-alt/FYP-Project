import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../cubit/broker_document_cubit.dart';
import '../cubit/broker_document_state.dart';

class DocumentPage extends StatefulWidget {
  final String orderId;
  const DocumentPage({Key? key, required this.orderId}) : super(key: key);

  @override
  State<DocumentPage> createState() => _DocumentPageState();
}

class _DocumentPageState extends State<DocumentPage> {
  @override
  void initState() {
    super.initState();
    context.read<BrokerDocumentCubit>().loadDocument(widget.orderId);
  }

  Widget _buildDocRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), textAlign: TextAlign.right),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Icon(Icons.download, color: AppColors.secondaryPurple),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: BlocBuilder<BrokerDocumentCubit, BrokerDocumentState>(
          builder: (context, state) {
            if (state is BrokerDocumentLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is BrokerDocumentLoaded) {
               final doc = state.document;
               return Container(
                 width: double.infinity,
                 padding: const EdgeInsets.all(24),
                 decoration: BoxDecoration(
                   color: Colors.white,
                   borderRadius: BorderRadius.circular(16),
                   border: Border.all(color: AppColors.border),
                 ),
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.center,
                   children: [
                     const Text('Bilty / Consignment Note', style: AppTextStyles.heading2),
                     const SizedBox(height: 8),
                     Text('Doc No: ${doc.id}', style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                     const SizedBox(height: 32),
                     _buildDocRow('Order ID', doc.orderId),
                     _buildDocRow('Date', doc.date),
                     _buildDocRow('From', doc.routeFrom),
                     _buildDocRow('To', doc.routeTo),
                     _buildDocRow('Weight', '${doc.weight} / ${doc.units} Units\n${doc.itemDetails}'),
                     _buildDocRow('Transport', doc.transporterName),
                     const SizedBox(height: 64),
                     Align(
                       alignment: Alignment.bottomLeft,
                       child: Column(
                         crossAxisAlignment: CrossAxisAlignment.start,
                         children: [
                           Container(
                             height: 40,
                             width: 120,
                             decoration: BoxDecoration(
                               border: Border(bottom: BorderSide(color: AppColors.textPrimary.withOpacity(0.2))),
                             ),
                             child: const Text('Signature Placeholder', style: TextStyle(fontFamily: 'cursive', color: Colors.grey)),
                           ),
                           const SizedBox(height: 8),
                           const Text('Authorised Signature', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                         ],
                       ),
                     ),
                   ],
                 ),
               );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
