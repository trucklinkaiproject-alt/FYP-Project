import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../widgets/role_button.dart';

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              // Logo placeholder
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.local_shipping,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'TruckLink AI',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Smart Logistics.\nStronger Connections.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  height: 1.3,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 40),
              // Truck Image placeholder
              Container(
                height: 200,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.image_outlined,
                  size: 64,
                  color: Colors.black12,
                ),
              ),
              const SizedBox(height: 40),
              const Text(
                'Select your role to continue',
                style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 24),
              RoleButton(
                title: 'I\'m a Shipper / Customer',
                subtitle: 'Book & Track Shipments',
                icon: Icons.person_outline,
                color: AppColors.primaryBlue,
                onTap: () {
                  Navigator.pushReplacementNamed(context, AppRouter.dashboard);
                },
              ),
              RoleButton(
                title: 'I\'m a Broker',
                subtitle: 'Manage & Assign Loads',
                icon: Icons.business_center_outlined,
                color: AppColors.secondaryPurple,
                onTap: () {
                  Navigator.pushReplacementNamed(context, '/broker-dashboard');
                },
              ),
              RoleButton(
                title: 'I\'m a Transporter / Driver',
                subtitle: 'Deliver & Update Status',
                icon: Icons.local_shipping_outlined,
                color: AppColors.tertiaryGreen,
                onTap: () {
                  Navigator.pushNamed(context, AppRouter.transporterLogin);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
