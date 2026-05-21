import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:life_boost_bd/gen/fonts.gen.dart';
import 'app_colors.dart';

class AppTheme {


  // ================= LIGHT THEME =================
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: FontFamily.pro,

    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.secondary,
      onSecondary: Colors.white,
      error: AppColors.error,
      onError: Colors.white,
      background: AppColors.backgroundLight,
      onBackground: AppColors.textPrimary,
      surface: AppColors.surfaceLight,
      onSurface: AppColors.textPrimary,
    ),

    scaffoldBackgroundColor: AppColors.backgroundLight,

    // 🌟 AppBar
    appBarTheme: AppBarTheme(
      centerTitle: true, // টাইটেল মাঝখানে থাকবে
      elevation: 0, // শ্যাডো বন্ধ করার জন্য
      scrolledUnderElevation: 0, // স্ক্রোল করলে কালার চেঞ্জ হওয়া বন্ধ করবে
      backgroundColor: AppColors.primary, // আপনার ডিফাইন করা প্রাইমারি কালার
      foregroundColor: Colors.white, // টেক্সট এবং আইকনের ডিফল্ট কালার

      // ১. অ্যাপবারের টাইটেল স্টাইল (ফন্ট সাইজ এবং ওয়েট)
      titleTextStyle: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        fontFamily: FontFamily.pro,
      ),

      // ২. অ্যাপবারের আইকনগুলোর স্টাইল (ব্যাক বাটন বা মেনু বাটন)
      iconTheme: const IconThemeData(
        color: Colors.white,
        size: 24,
      ),

      // ৩. অ্যাপবারের ডানদিকের আইকনগুলোর (Actions) স্টাইল
      actionsIconTheme: const IconThemeData(
        color: Colors.white,
        size: 24,
      ),

      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: AppColors.primary, // স্ট্যাটাস বার কালার
        statusBarIconBrightness: Brightness.light, // স্ট্যাটাস বারের আইকন সাদা দেখাবে
        statusBarBrightness: Brightness.dark, // iOS-এর জন্য

        systemNavigationBarColor: AppColors.primary, // ফোনের নিচের নেভিগেশন বার কালার
        systemNavigationBarIconBrightness: Brightness.light, // নেভিগেশন বারের আইকন (Back, Home) সাদা হবে
        systemNavigationBarDividerColor: Colors.transparent, // ছোট ডিভাইডারের কালার
      ),

      // ৫. অ্যাপবারের নিচের বর্ডার (যদি হালকা কোনো লাইন দিতে চান)
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(0), // দরকার হলে এখানে কার্ভ দিতে পারেন
        ),
      ),
    ),
    // 🌟 Card (soft shadow)
    cardTheme: CardThemeData(
      color: AppColors.surfaceLight,
      elevation: 3,
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),

    // 🌟 Buttons (modern feel)
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),

    // 🌟 Input (soft UI)
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.border),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: AppColors.border),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.primary, width: 1.6),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.red),
      ),
    ),

    // 🌟 Divider
    dividerTheme: const DividerThemeData(
      thickness: 1,
      color: AppColors.border,
    ),

    // 🌟 ListTile (better spacing)
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: 16),
      iconColor: AppColors.primary,
    ),
  );

  // ================= DARK THEME =================
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: FontFamily.pro,

    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.primaryDark,
      onPrimary: Colors.white,
      secondary: AppColors.secondary,
      onSecondary: Colors.black,
      error: AppColors.error,
      onError: Colors.white,
      background: AppColors.backgroundDark,
      onBackground: Colors.white,
      surface: AppColors.surfaceDark,
      onSurface: Colors.white,
    ),

    scaffoldBackgroundColor: AppColors.backgroundDark,

    // 🌙 AppBar (clean dark)
    // 🌙 AppBar (Dark Mode)
    appBarTheme: AppBarTheme(
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0, // স্ক্রোল করলে কালার পরিবর্তন রোধ করতে
      backgroundColor: AppColors.primaryDark, // আপনার ডার্ক থিমের মেইন কালার
      foregroundColor: Colors.white, // টাইটেল এবং আইকন কালার

      // ১. টাইটেল টেক্সট স্টাইল
      titleTextStyle: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: Colors.white,
        letterSpacing: 0.5,
      ),

      // ২. ব্যাক বাটন এবং লিডিং আইকন থিম
      iconTheme: const IconThemeData(
        color: Colors.white,
        size: 24,
      ),

      // ৩. ডানদিকের অ্যাকশন আইকন থিম
      actionsIconTheme: const IconThemeData(
        color: Colors.white,
        size: 24,
      ),

      // ৪. স্ট্যাটাস বার কনফিগারেশন
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: AppColors.primary,
        systemNavigationBarColor: AppColors.primary,
        systemNavigationBarIconBrightness: Brightness.light,
        statusBarIconBrightness: Brightness.light, // আইকন সাদা থাকবে
        statusBarBrightness: Brightness.dark, // iOS এর জন্য ডার্ক থিম মোড
      ),

      // ৫. সারফেস টিন্ট (Material 3 এর জন্য এটি ০ রাখা ভালো ডার্ক মোডে)
      surfaceTintColor: Colors.transparent,
    ),
    // 🌙 Card (soft dark surface)
    cardTheme: CardThemeData(
      color: AppColors.surfaceDark,
      elevation: 2,
      shadowColor: Colors.black54,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),

    // 🌙 Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: AppColors.primaryDark,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    ),

    // 🌙 Input (dark-friendly)
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF1A1A1A),

      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.grey),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.grey),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.primaryDark, width: 1.6),
      ),
    ),

    // 🌙 Divider
    dividerTheme: const DividerThemeData(
      thickness: 1,
      color: Colors.white12,
    ),

    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: 16),
      iconColor: AppColors.secondary,
    ),
  );



  static void setLightStyle() {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: AppColors.primary,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: AppColors.primary,
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarDividerColor: Colors.transparent,
    ));
  }

  static void setDarkStyle() {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarColor: AppColors.primaryDark,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
      systemNavigationBarColor: AppColors.primaryDark,
      systemNavigationBarIconBrightness: Brightness.light,
      systemNavigationBarDividerColor: Colors.transparent,
    ));
  }

}