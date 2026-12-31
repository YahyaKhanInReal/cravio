import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cravio/Core/Constants/AppAssets/app_images.dart';
import 'package:cravio/Core/theme/app_colors.dart';
import 'package:cravio/CustomWidgets/AppButtons/primary_button.dart';

import 'on_boarding_model.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingModel> _pages = [
    OnboardingModel(
      title: 'Food you will love',
      subtitle: 'Browse burgers, pizza, rice and more,\nall fresh from our kitchen.',
      centerImage: AppImages.burgerImage,
      topLeftImage: AppImages.pizzaSliceImage,
      topRightImage: AppImages.colaImage,
      bottomLeftImage: AppImages.shwarmaImage,
      bottomRightImage: AppImages.friesImage,
    ),
    OnboardingModel(
      title: 'Track every step',
      subtitle: 'See your order move live\nfrom the kitchen to your door.',
      centerImage: AppImages.scooterImage,
      topLeftImage: AppImages.receiptImage,
      topRightImage: AppImages.orderPreparingImage,
      bottomLeftImage: AppImages.soopImage,
      bottomRightImage: AppImages.locationImage,
    ),
    OnboardingModel(
      title: 'Pay when it arrives',
      subtitle: 'No card needed. Give the rider cash\nat your door.',
      centerImage: AppImages.cashImage,
      topLeftImage: AppImages.callImage,
      topRightImage: AppImages.checkMarkImage,
      bottomLeftImage: AppImages.bagImage,
      bottomRightImage: AppImages.biryaniImage,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [

            // PageView for onboarding content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  final data = _pages[index];
                  return Column(
                    children: [
                      // Top Skip button
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.primarySoft,
                          borderRadius: .circular(20)
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                if (_currentPage < _pages.length - 1)
                                  TextButton(
                                    onPressed: () {
                                      _pageController.animateToPage(
                                        _pages.length - 1,
                                        duration: const Duration(milliseconds: 400),
                                        curve: Curves.easeInOut,
                                      );
                                    },
                                    child: Text(
                                      'Skip',
                                      style: GoogleFonts.plusJakartaSans(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  )
                                else
                                  const SizedBox(height: 40),
                              ],
                            ),
                            // Illustration Container
                            SizedBox(
                              height: 450,
                              width: double.infinity,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  // Large circular background behind the burger
                                  Container(
                                    width: 270,
                                    height: 270,
                                    decoration: const BoxDecoration(
                                      color: AppColors.surface,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  // Central Burger
                                  Image.asset(
                                    _currentPage == 0 ? AppImages.burgerImage
                                        : _currentPage == 1 ? AppImages.scooterImage
                                        : AppImages.cashImage,
                                    width: 190,
                                    height: 190,
                                    fit: BoxFit.contain,
                                  ),
                                  // Top-Left: Fries
                                  Positioned(
                                    top: 55,
                                    left: 70,
                                    child: Image.asset(
                                      _currentPage == 0 ?
                                      AppImages.friesImage :
                                      _currentPage == 1 ?
                                      AppImages.receiptImage : AppImages.callImage,
                                      width: 120,
                                      height: 120,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  // Top-Right: Cola
                                  Positioned(
                                    top: 55,
                                    right: 70,
                                    child: Image.asset(
                                      _currentPage == 0 ?
                                      AppImages.colaImage :
                                      _currentPage == 1 ?
                                      AppImages.orderPreparingImage : AppImages.checkMarkImage,
                                      width: 120,
                                      height: 120,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  // Bottom-Left: Pizza Slice
                                  Positioned(
                                    bottom: 65,
                                    left: 70,
                                    child: Image.asset(
                                      _currentPage == 0 ?
                                      AppImages.pizzaSliceImage :
                                      _currentPage == 1 ?
                                      AppImages.orderReadyImage : AppImages.bagImage,
                                      width: 120,
                                      height: 120,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                  // Bottom-Right: Shawarma / Wrap
                                  Positioned(
                                    bottom: 65,
                                    right: 70,
                                    child: Image.asset(
                                      _currentPage == 0 ?
                                      AppImages.shwarmaImage :
                                      _currentPage == 1 ?
                                      AppImages.locationImage : AppImages.biryaniImage,
                                      width: 120,
                                      height: 120,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      // Page Indicators
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          _pages.length,
                          (dotIndex) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: _currentPage == dotIndex ? 20 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _currentPage == dotIndex
                                  ? AppColors.primary
                                  : AppColors.border,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      // Title
                      Text(
                        data.title,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // Subtitle
                      Text(
                        data.subtitle,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 15,
                          fontWeight: FontWeight.w400,
                          color: AppColors.textSecondary,
                          height: 1.4,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            // Bottom Action Button using PrimaryButton
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: PrimaryButton(
                btnLabel: _currentPage == _pages.length - 1 ? 'Get started' : 'Next',
                onTap: () {
                  if (_currentPage < _pages.length - 1) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    // Action on Get started
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

