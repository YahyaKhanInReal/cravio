import 'package:cravio/Features/Screens/chooseRole/role_model.dart';
import 'package:flutter/material.dart';
import 'package:cravio/Core/Constants/AppAssets/app_images.dart';
import 'package:cravio/Core/theme/app_colors.dart';
import 'package:cravio/CustomWidgets/AppButtons/primary_button.dart';
import 'package:cravio/Core/theme/app_text_styles.dart';

class ChooseRoleScreen extends StatefulWidget {
  const ChooseRoleScreen({super.key});

  @override
  State<ChooseRoleScreen> createState() => _ChooseRoleScreenState();
}

class _ChooseRoleScreenState extends State<ChooseRoleScreen> {
  String _selectedRole = 'Customer';

  final List<RoleModel> _roles = [
    RoleModel(
      title: 'Customer',
      subtitle: 'Order food and track it live',
      imagePath: AppImages.bagImage,
    ),
    RoleModel(
      title: 'Restaurant',
      subtitle: 'Manage menu and orders',
      imagePath: AppImages.orderPreparingImage,
    ),
    RoleModel(
      title: 'Rider',
      subtitle: 'Pick up and deliver orders',
      imagePath: AppImages.scooterImage,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Text(
                'How will you use\nCravio?',
                style: AppTextStyles.heading,
              ),
              const SizedBox(height: 8),
              Text(
                'Choose your role to continue',
                style: AppTextStyles.body,
              ),
              const SizedBox(height: 24),
              // Role Cards & Helper Text in Expanded ScrollView
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListView.builder(
                        itemCount: _roles.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final role = _roles[index];
                          final isSelected = _selectedRole == role.title;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedRole = role.title;
                              });
                            },
                            child: Container(
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isSelected ? const Color(0xFFFFF8F3) : Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isSelected ? AppColors.primary : AppColors.border,
                                  width: isSelected ? 1.5 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  // Icon Container
                                  Container(
                                    width: 64,
                                    height: 64,
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFECE0),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Image.asset(
                                      role.imagePath,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  // Title and Subtitle
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          role.title,
                                          style: AppTextStyles.title,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          role.subtitle,
                                          style: AppTextStyles.body,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  // Radio Indicator
                                  Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: isSelected ? AppColors.primary : AppColors.border,
                                        width: isSelected ? 6 : 2,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 10),
                      // Helper text
                      Text(
                        'Customers and riders can create an account. The restaurant can only log in.',
                        style: AppTextStyles.body,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Pinned Continue Button at the bottom end of the page
              PrimaryButton(
                btnLabel: 'Continue',
                onTap: () {
                  // Proceed based on _selectedRole
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
