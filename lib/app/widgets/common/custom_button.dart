import 'package:flutter/material.dart';
import 'package:life_boost_bd/app/core/theme/app_colors.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed; // এটি nullable করা হয়েছে
  final bool isLoading;
  final Color? color;
  final double borderRadius;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.color,
    this.borderRadius = 15,
  });

  @override
  Widget build(BuildContext context) {
    // বাটনটি কি ডিজেবল কি না তা চেক করা হচ্ছে
    bool isDisabled = onPressed == null || isLoading;

    // ডিজেবল থাকলে হালকা গ্রে কালার, আর একটিভ থাকলে আপনার দেওয়া কালার
    Color buttonColor = isDisabled
        ? Colors.grey.shade400
        : (color ?? AppColors.primary);

    return AnimatedContainer( // অ্যানিমেশনের জন্য AnimatedContainer ব্যবহার করা হয়েছে
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: isDisabled ? [] : [ // ডিজেবল থাকলে শ্যাডো থাকবে না
          BoxShadow(
            color: buttonColor.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
        gradient: LinearGradient(
          colors: [
            buttonColor,
            isDisabled ? Colors.grey.shade400 : buttonColor,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(borderRadius),
          // ডিজেবল বা লোডিং থাকলে ক্লিক কাজ করবে না
          onTap: isDisabled ? null : onPressed,
          child: Center(
            child: isLoading
                ? const SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            )
                : Text(
              text,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: isDisabled ? Colors.white70 : Colors.white,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}