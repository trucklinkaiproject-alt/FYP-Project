import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/widgets/bottom_nav_bar.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({Key? key}) : super(key: key);

  Widget _buildProfileOption({
    required IconData icon,
    required String title,
    bool isDestructive = false,
    VoidCallback? onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isDestructive ? const Color(0xFFFEE2E2) : AppColors.background,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          color: isDestructive
              ? const Color(0xFFEF4444)
              : AppColors.textPrimary,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 14,
          color: isDestructive
              ? const Color(0xFFEF4444)
              : AppColors.textPrimary,
        ),
      ),
      trailing: isDestructive
          ? null
          : const Icon(
              Icons.chevron_right,
              color: AppColors.textSecondary,
              size: 20,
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
        automaticallyImplyLeading: false, // Using bottom nav
        title: const Text('My Profile', style: AppTextStyles.heading2),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
                    child: const Icon(
                      Icons.person,
                      size: 50,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('John Doe', style: AppTextStyles.heading2),
                  const SizedBox(height: 4),
                  const Text(
                    'Shipper / Customer',
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildProfileOption(
                    icon: Icons.person_outline,
                    title: 'Personal Information',
                  ),
                  const Divider(height: 1, color: AppColors.border),
                  _buildProfileOption(
                    icon: Icons.business_center_outlined,
                    title: 'Business Details',
                  ),
                  const Divider(height: 1, color: AppColors.border),
                  _buildProfileOption(
                    icon: Icons.payment,
                    title: 'Payment Methods',
                  ),
                  const Divider(height: 1, color: AppColors.border),
                  _buildProfileOption(
                    icon: Icons.location_on_outlined,
                    title: 'Saved Addresses',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildProfileOption(
                    icon: Icons.help_outline,
                    title: 'Help & Support',
                  ),
                  const Divider(height: 1, color: AppColors.border),
                  _buildProfileOption(
                    icon: Icons.settings_outlined,
                    title: 'Settings',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: _buildProfileOption(
                icon: Icons.logout,
                title: 'Log Out',
                isDestructive: true,
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRouter.roleSelection,
                    (route) => false,
                  );
                },
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavBar(
        currentIndex: 4,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, AppRouter.dashboard);
          } else if (index == 1) {
            Navigator.pushReplacementNamed(context, AppRouter.orderHistory);
          } else if (index == 2) {
            Navigator.pushNamed(context, AppRouter.createOrder);
          } else if (index == 3) {
            Navigator.pushReplacementNamed(context, AppRouter.alerts);
          }
        },
      ),
    );
  }
}
