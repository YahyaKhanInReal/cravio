import 'package:cravio/Core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class AppTextStyles {
  static final heading = GoogleFonts.plusJakartaSans(
      fontSize: 28, fontWeight: FontWeight.w700, height: 36 / 28);
  static final title = GoogleFonts.plusJakartaSans(
      fontSize: 18, fontWeight: FontWeight.w600, height: 26 / 18);
  static final bodyStrong = GoogleFonts.plusJakartaSans(
      fontSize: 15, fontWeight: FontWeight.w600, height: 22 / 15);
  static final body = GoogleFonts.plusJakartaSans(
    color: AppColors.textPrimary,
      fontSize: 15, fontWeight: FontWeight.w400, height: 22 / 15);
  static final label = GoogleFonts.plusJakartaSans(
      fontSize: 13, fontWeight: FontWeight.w500, height: 18 / 13);
  static final caption = GoogleFonts.plusJakartaSans(
      fontSize: 12, fontWeight: FontWeight.w400, height: 16 / 12);
  static final button = GoogleFonts.plusJakartaSans(
      fontSize: 16, fontWeight: FontWeight.w600, height: 24 / 16 ,
      color: AppColors.textOnPrimary);
}