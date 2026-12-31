import 'package:cravio/Core/theme/app_colors.dart';
import 'package:cravio/Core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String btnLabel;
  final VoidCallback onTap;
  const PrimaryButton({super.key, required this.btnLabel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        alignment: .center,
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: .circular(12),
        ),
        child: Text(btnLabel,style: AppTextStyles.button),
      ),
    );
  }
}
