import 'package:cravio/Core/Constants/AppAssets/app_icons.dart';
import 'package:cravio/Core/Constants/AppAssets/app_images.dart';
import 'package:cravio/Core/theme/app_colors.dart';
import 'package:cravio/CustomWidgets/AppButtons/primary_button.dart';
import 'package:cravio/CustomWidgets/AppTextField/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../Core/theme/app_text_styles.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: EdgeInsetsGeometry.all(16),
          children: [
            Image.asset(AppImages.loginWelcomeImage),
            const SizedBox(height: 16),
            //Main Heading
            Text('Welcome back', style: AppTextStyles.heading),
            Row(
              children: [
                Text(
                  "Login as a Customer.",
                  style: AppTextStyles.body.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                TextButton(onPressed: () {}, child: Text("Change")),
              ],
            ),
            const SizedBox(height: 16),
            ///Form Fields of Email and Password
            Text("Email", style: AppTextStyles.label),
            const SizedBox(height: 14),
            CustomTextField(
              prefixIcon: Icon(AppIcons.mail),
              hintText: "you@example.com",
            ),
            const SizedBox(height: 20),
            Text("Password", style: AppTextStyles.label),
            const SizedBox(height: 14),
            CustomTextField(
              obscureText: true,
              prefixIcon: Icon(AppIcons.lock),
              suffixIcon: Icon(AppIcons.eye),
              hintText: "Enter your password",
            ),
            const SizedBox(height: 10),
            //Forgot button
            Align(
              alignment: .centerEnd,
              child: TextButton(
                onPressed: () {},
                child: Text("Forgot Password?"),
              ),
            ),
            const SizedBox(height: 15),
            //Login Button
            PrimaryButton(btnLabel: "Login", onTap: () {}),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: .center,
              children: [
                Text("New to Cravio?", style: AppTextStyles.body),
                TextButton(onPressed: () {}, child: Text("Sign up")),
              ],
            )
          ],
        ),
      ),
    );
  }
}
