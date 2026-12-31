import 'package:cravio/Core/Constants/AppAssets/app_icons.dart';
import 'package:cravio/Core/Constants/AppAssets/app_images.dart';
import 'package:cravio/Core/theme/app_colors.dart';
import 'package:cravio/Core/theme/app_text_styles.dart';
import 'package:cravio/CustomWidgets/AppCards/custom_card.dart';
import 'package:cravio/CustomWidgets/AppTextField/custom_text_field.dart';
import 'package:flutter/material.dart';

import 'home_product_model.dart';
import 'menu_categories_model.dart';

class HomeMenuScreen extends StatefulWidget {
  const HomeMenuScreen({super.key});

  @override
  State<HomeMenuScreen> createState() => _HomeMenuScreenState();
}

class _HomeMenuScreenState extends State<HomeMenuScreen> {

  final List<MenuCategoriesModel> categoryList = [
    MenuCategoriesModel(
        image: AppImages.orderReadyImage,
        title: "All"
    ),
    MenuCategoriesModel(
        image: AppImages.burgerImage,
        title: "Burgers"
    ),
    MenuCategoriesModel(
        image: AppImages.pizzaSliceImage,
        title: "Pizza"
    ),
    MenuCategoriesModel(
        image: AppImages.biryaniImage,
        title: "Rice"
    ),
    MenuCategoriesModel(
        image: AppImages.shwarmaImage,
        title: "Shwarma"
    ),
  ];

  final List<HomeProductModel> productsList = [
    HomeProductModel(
      title: "Zinger Burger",
      image: AppImages.burgerImage,
      price: 500
    ),
    HomeProductModel(
        title: "Chicken Biryani",
        image: AppImages.biryaniImage,
        price: 350
    ),
    HomeProductModel(
        title: "Chicken Karahi",
        image: AppImages.karahiImage,
        price: 1500
    ),
    HomeProductModel(
        title: "Chicken Shwarma",
        image: AppImages.shwarmaImage,
        price: 250
    ),
    HomeProductModel(
        title: "Pizza",
        image: AppImages.pizzaSliceImage,
        price: 2000
    ),
    HomeProductModel(
        title: "Zinger Burger",
        image: AppImages.burgerImage,
        price: 500
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            const SizedBox(height: 10),
            /// Top name and location
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.asset(AppImages.locationImage, width: 24, height: 24),
              ),
              title: Text(
                "Hi Yahya, Deliver to",
                style: AppTextStyles.body.copyWith(color: AppColors.textSecondary),
              ),
              subtitle: Text(
                "Swat Mingora, Pakistan",
                style: AppTextStyles.bodyStrong,
              ),
            ),
            const SizedBox(height: 15),
            /// Search Field
            CustomTextField(
              prefixIcon: Icon(AppIcons.search, color: AppColors.textSecondary),
              hintText: "Search food",
            ),
            const SizedBox(height: 15),
            
            /// Home Banner
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                AppImages.heroBannerImage,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            /// Categories Horizontal List
            SizedBox(
              height: 120,
              child: ListView.builder(
                itemCount: categoryList.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (BuildContext context, int index) {
                  return Container(
                    margin: const EdgeInsets.only(right: 12),
                    child: Column(
                      children: [
                        Container(
                          width: 80,
                          height: 80,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: index == 0 ?  AppColors.primary : AppColors.surface,
                            borderRadius: BorderRadius.circular(24),
                            border: Border.all(
                              color: AppColors.border,
                              width: 1,
                            ),
                          ),
                          child: Image.asset(
                            categoryList[index].image,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          categoryList[index].title,
                          style: AppTextStyles.label,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),

            /// All Food Section Title
            Text("All Food", style: AppTextStyles.title),
            const SizedBox(height: 12),

            /// Products Grid View
            GridView.builder(
              itemCount: productsList.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.82,
              ),
              itemBuilder: (BuildContext context, int index) {
                final product = productsList[index];
                return CustomCard(
                  title: product.title ?? '',
                  price: 'Rs ${product.price ?? 0}',
                  imagePath: product.image ?? '',
                );
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
