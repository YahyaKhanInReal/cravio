import 'package:cravio/Core/Constants/AppAssets/app_icons.dart';
import 'package:cravio/Core/Constants/AppAssets/app_images.dart';
import 'package:cravio/Core/theme/app_colors.dart';
import 'package:cravio/CustomWidgets/AppButtons/primary_button.dart';
import 'package:cravio/CustomWidgets/AppTextField/custom_text_field.dart';
import 'package:flutter/material.dart';

import '../../../Core/theme/app_text_styles.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Checkout' ,style: AppTextStyles.title.copyWith(
          color: AppColors.textPrimary
        )),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: .all(16),
                children: [
                  ///Address
                  Text("Delivery Address"),
                  const SizedBox(height: 10),
                  CustomTextField(
                    prefixIcon: Icon(AppIcons.pin),
                    hintText: "House 12, Street 03, Bahria Town Phase 8",
                  ),
        
                  SizedBox(height: 20,),
        
                  ///Phone Number
                  Text("Phone"),
                  const SizedBox(height: 10),
                  CustomTextField(
                    prefixIcon: Icon(AppIcons.phone),
                    hintText: "+923001234567",
                  ),
        
                  SizedBox(height: 20,),
        
                  ///Payment Method
                  Container(
                    padding: .symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: AppColors.surface,
                      border: Border.all(
                        color: AppColors.border,
                        width: 1
                      )
                    ),
                    child: ListTile(
                      leading: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: AppColors.primarySoft
                        ),
                        child: Image.asset(AppImages.cashImage),
                      ),
                      title: Text("Payment",style: AppTextStyles.body.copyWith(
                        color: AppColors.textSecondary
                      ),),
                      subtitle: Text("Cash On Delivery",style: AppTextStyles.bodyStrong,),
                    ),
                  ),
                  SizedBox(height: 20,),
                  Container(
                    padding: .all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: AppColors.surface,
                      border: Border.all(
                        color: AppColors.border,
                        width: 1
                      )
                    ),
                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text("Summary",style: AppTextStyles.title,),
                        const SizedBox(height: 10),
        
                        ListTile(
                          contentPadding: .zero,
                          title: Text("1x chicken karahi",style: AppTextStyles.body.copyWith(
                              color: AppColors.textSecondary
                          ),),
                          trailing: Text("Rs 1560",style: AppTextStyles.body,),
                        ),
                        ListTile(
                          contentPadding: .zero,
                          title: Text("3x Fries",style: AppTextStyles.body.copyWith(
                              color: AppColors.textSecondary
                          ),),
                          trailing: Text("Rs 1250",style: AppTextStyles.body),
                        ),
                        ListTile(
                          contentPadding: .zero,
                          title: Text("2x cola ",style: AppTextStyles.body.copyWith(
                              color: AppColors.textSecondary
                          ),),
                          trailing: Text("Rs 1150",style: AppTextStyles.body),
                        ),
                        Divider(color: AppColors.border,),
                        ListTile(
                          contentPadding: .zero,
                          title: Text("Sub total",style: AppTextStyles.body.copyWith(
                              color: AppColors.textSecondary
                          ),),
                          trailing: Text("Rs 11050",style: AppTextStyles.body),
                        ),
                        ListTile(
                          contentPadding: .zero,
                          title: Text("Total",style: AppTextStyles.bodyStrong,),
                          trailing: Text("Rs 11100",style: AppTextStyles.bodyStrong,),
                        ),
                      ],
                    )
                  )
                ],
              ),
            ),
            Divider(color: AppColors.border, thickness: 1),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: PrimaryButton(btnLabel: "Place Order , Rs 11100", onTap: (){}),
            )
          ],
        ),
      )
    );
  }
}
