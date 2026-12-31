import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cravio/Core/Constants/AppAssets/app_images.dart';
import '../../../Core/theme/app_colors.dart';
import '../OnBoarding/on_boarding.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {


  @override
  void initState() {
    nextScreen();
    super.initState();
  }


  Future<void> nextScreen()async{
    await Future.delayed(const Duration(seconds: 3));
    if(!mounted) return;
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => OnBoardingScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryDark, // Rich burnt orange background matching ST-01 Splash
      body: SafeArea(
        child: SizedBox.expand(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              // Illustration Section with circular background and floating food items
              SizedBox(
                width: 300,
                height: 300,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Large circular background behind the burger
                    Container(
                      width: 250,
                      height: 250,
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    // Central Burger
                    Image.asset(
                      AppImages.burgerImage,
                      width: 170,
                      height: 170,
                      fit: BoxFit.contain,
                    ),
                    // Top-Left: Fries
                    Positioned(
                      top: 15,
                      left: 20,
                      child: Image.asset(
                        AppImages.friesImage,
                        width: 80,
                        height: 80,
                        fit: BoxFit.contain,
                      ),
                    ),
                    // Top-Right: Cola
                    Positioned(
                      top: 20,
                      right: 25,
                      child: Image.asset(
                        AppImages.colaImage,
                        width: 80,
                        height: 80,
                        fit: BoxFit.contain,
                      ),
                    ),
                    // Bottom-Left: Pizza Slice
                    Positioned(
                      bottom: 25,
                      left: 15,
                      child: Image.asset(
                        AppImages.pizzaSliceImage,
                        width: 80,
                        height: 80,
                        fit: BoxFit.contain,
                      ),
                    ),
                    // Bottom-Right: Shawarma / Wrap
                    Positioned(
                      bottom: 20,
                      right: 20,
                      child: Image.asset(
                        AppImages.shwarmaImage,
                        width: 80,
                        height: 80,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              // App Title
              Text(
                'FoodNest',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              // Subtitle
              Text(
                'Fresh food, delivered to your door.',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
