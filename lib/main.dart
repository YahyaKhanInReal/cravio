import 'package:cravio/Features/AuthScreens/create_customer_account.dart';
import 'package:cravio/Features/AuthScreens/create_rider_account.dart';
import 'package:cravio/Features/AuthScreens/login_screen.dart';
import 'package:cravio/Features/Screens/Cart%20and%20Checkout/checkout.dart';
import 'package:flutter/material.dart';
import 'package:cravio/Core/theme/app_theme.dart';

import 'Features/Screens/Cart and Checkout/add_to_cart.dart';
import 'Features/Screens/HomeMenu/home_menu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FoodNest',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const CheckoutScreen(),
    );
  }
}
