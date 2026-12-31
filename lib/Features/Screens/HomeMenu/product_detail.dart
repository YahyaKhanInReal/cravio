import 'package:cravio/Core/Constants/AppAssets/app_icons.dart';
import 'package:cravio/Core/Constants/AppAssets/app_images.dart';
import 'package:cravio/Core/theme/app_colors.dart';
import 'package:cravio/Core/theme/app_text_styles.dart';
import 'package:cravio/CustomWidgets/AppButtons/primary_button.dart';
import 'package:flutter/material.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Scrollable Content Area
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  /// Product Detail Main Image with Back Button
                  Stack(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 420,
                        decoration: const BoxDecoration(
                          color: AppColors.primarySoft,
                        ),
                        child: Container(
                          height: 350,
                          width: 350,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.surface,
                          ),
                          child: Center(
                            child: Image.asset(
                              AppImages.burgerImage,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                      // Back Button
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        child: CircleAvatar(
                          backgroundColor: AppColors.surface,
                          child: IconButton(
                            icon: const Icon(AppIcons.back, color: AppColors.textPrimary),
                            onPressed: (){},
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  /// Product Detail Info Card
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                    decoration: const BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Category Name
                        Container(
                          alignment: Alignment.center,
                          width: 100,
                          height: 35,
                          decoration: BoxDecoration(
                            color: AppColors.primarySoft,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: TextButton(
                            onPressed: () {},
                            child: Text(
                              "Category",
                              style: AppTextStyles.label.copyWith(color: AppColors.primary),
                            ),
                          ),
                        ),

                        /// Product Name and Price
                        const SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                "Zinger Burger",
                                style: AppTextStyles.heading.copyWith(
                                  color: AppColors.textPrimary,
                                ),
                              ),
                            ),
                            Text(
                              "Rs 500",
                              style: AppTextStyles.heading.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),
                        /// Product Description
                        Text(
                          "Crispy fried chicken fillet with fresh lettuce, tomato, cheese and garlic mayo in a soft sesame bun.",
                          style: AppTextStyles.body.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Divider(thickness: 1, color: AppColors.border),

                        /// Select Quantity
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text("Quantity", style: AppTextStyles.title),
                          subtitle: Text(
                            "Total Rs 1,100",
                            style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 36,
                                height: 36,
                                decoration: const BoxDecoration(
                                  color: AppColors.primarySoft,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(AppIcons.minus, color: AppColors.primary),
                              ),
                              const SizedBox(width: 10),
                              Text("1", style: AppTextStyles.bodyStrong),
                              const SizedBox(width: 10),
                              Container(
                                width: 36,
                                height: 36,
                                decoration: const BoxDecoration(
                                  color: AppColors.primary,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(AppIcons.plus, color: AppColors.surface),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// Pinned Add to Cart Button at the bottom of the screen
            Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: PrimaryButton(
                btnLabel: "Add to Cart Rs 1,100",
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
