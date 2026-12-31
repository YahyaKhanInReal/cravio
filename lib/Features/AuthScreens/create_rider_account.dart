import 'package:cravio/Core/theme/app_colors.dart';
import 'package:cravio/Core/theme/app_text_styles.dart';
import 'package:cravio/CustomWidgets/AppButtons/primary_button.dart';
import 'package:flutter/material.dart';

import '../../Core/Constants/AppAssets/app_icons.dart';
import '../../CustomWidgets/AppTextField/custom_text_field.dart';

class CreateRiderAccountScreen extends StatelessWidget {
  const CreateRiderAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Create rider account",style: AppTextStyles.title.copyWith(
            color: AppColors.textPrimary
        )),
      ),
      body: ListView(
        padding: EdgeInsetsGeometry.all(16),
        children: [
          Text("Deliver orders and collect the cash.This creates a rider account.",
            style: AppTextStyles.body.copyWith(
                color: AppColors.textSecondary
            ),),
          SizedBox(height: 25,),
          ///Full Name
          Text("Full name", style: AppTextStyles.label),
          const SizedBox(height: 14),
          CustomTextField(
            prefixIcon: Icon(AppIcons.user),
            hintText: "Yahya Khan",
          ),
          const SizedBox(height: 20),

          ///Email
          Text("Email", style: AppTextStyles.label),
          const SizedBox(height: 14),
          CustomTextField(
            prefixIcon: Icon(Icons.email_outlined),
            hintText: "you@example.com",
          ),
          const SizedBox(height: 20),

          ///Phone
          Text("Phone", style: AppTextStyles.label),
          const SizedBox(height: 14),
          CustomTextField(
            prefixIcon: Icon(AppIcons.phone),
            hintText: "03478976584",
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 20),

          ///Password
          Text("Password", style: AppTextStyles.label),
          const SizedBox(height: 14),
          CustomTextField(
            obscureText: true,
            prefixIcon: Icon(AppIcons.lock),
            suffixIcon: Icon(AppIcons.eye),
            hintText: "Password",
          ),
          const SizedBox(height: 10),

          ///Confirm Password
          ///Password
          Text("Confirm password", style: AppTextStyles.label),
          const SizedBox(height: 14),
          CustomTextField(
            obscureText: true,
            prefixIcon: Icon(AppIcons.lock),
            suffixIcon: Icon(AppIcons.eye),
            hintText: "Confirm password",
          ),
          const SizedBox(height: 30),
          ///Login Button
          PrimaryButton(btnLabel: "Create rider account", onTap: (){})
        ],
      ),
    );
  }
}
