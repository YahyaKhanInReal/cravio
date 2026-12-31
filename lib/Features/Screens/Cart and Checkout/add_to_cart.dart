import 'package:cravio/Core/Constants/AppAssets/app_images.dart';
import 'package:cravio/Core/theme/app_text_styles.dart';
import 'package:cravio/CustomWidgets/AppButtons/primary_button.dart';
import 'package:cravio/CustomWidgets/AppCards/custom_cart_container.dart';
import 'package:flutter/material.dart';

import '../../../Core/theme/app_colors.dart';
import 'custom_cart_container_model.dart';


class AddToCartScreen extends StatefulWidget {
  const AddToCartScreen({super.key});

  @override
  State<AddToCartScreen> createState() => _AddToCartScreenState();
}

class _AddToCartScreenState extends State<AddToCartScreen> {

  final List<CustomCartContainerModel> cartList = [
    CustomCartContainerModel(
        "Zinger Burger",
        AppImages.burgerImage,
        500
    ),
    CustomCartContainerModel(
        "French Fries",
        AppImages.friesImage,
        300
    ),
    CustomCartContainerModel(
        "Coca Cola",
        AppImages.colaImage,
        200
    ),
    CustomCartContainerModel(
        "Chicken Shwarma",
        AppImages.shwarmaImage,
        300
    ),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: .all(16),
          children: [
            Text("Cart" , style: AppTextStyles.title,),
            const SizedBox(height: 20),
            SizedBox(
              height: 500,
              child: ListView.builder(
                itemCount: cartList.length,
                  itemBuilder: (BuildContext context , int index){
                return CustomCartContainer(
                    title: cartList[index].title.toString(),
                    price: "Rs ${cartList[index].price}".toString(),
                    imagePath: cartList[index].image.toString()
                );
              }),
            ),
            const SizedBox(height: 30),
            Container(
              decoration: BoxDecoration(
                borderRadius: .circular(16),
                border: .all(
                  color: AppColors.border,
                  width: 1
                ),
              ),
              child: Column(
                children: [
                  ListTile(
                    title: Text("Sub total",style: AppTextStyles.body.copyWith(
                      color: AppColors.textSecondary
                    ),),
                    trailing: Text("Rs 1560",style: AppTextStyles.body,),
                  ),
                  ListTile(
                    title: Text("Delivery Fee",style: AppTextStyles.body.copyWith(
                        color: AppColors.textSecondary
                    ),),
                    trailing: Text("Rs 150",style: AppTextStyles.body),
                  ),
                  ListTile(
                    title: Text("Total",style: AppTextStyles.bodyStrong,),
                    trailing: Text("Rs 1710",style: AppTextStyles.bodyStrong,),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            PrimaryButton(btnLabel: "Go to Checkout", onTap: (){})
          ],
        ),
      ),
    );
  }
}
