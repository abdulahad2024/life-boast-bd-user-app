import 'package:life_boost_bd/app/core/config/app_config.dart';

class ApiUrl {
  ApiUrl._();

  // Base API URL shorthand
  static const String _api = "${AppConfig.apiBaseUrl}/api";

  // --- Auth Routes ---
  static const String register = "$_api/signup";
  static const String login = "$_api/login";
  static const String logout = "$_api/logout";

  // --- User Profile & Account ---
  static const String profile = "$_api/user/profile";
  static const String updateProfile = "$_api/user/update";
  static const String deleteAccount = "$_api/user/delete-account";
  static const String activeAccount = "$_api/user/active-account";
  static const String referralNetwork = "$_api/my-referrals";

  static const String changePassword = "$_api/user/change-password";
  static const String customSecureOrder = "$_api/customize-secure-order";
  static const String myIncomeHistory = "$_api/my-income-history";
  static const String myIncomeSummary = "$_api/my-income-summary";


  static const String uddoktaOrder = "$_api/uddokta-order";

  // --- Password Recovery (নতুন যুক্ত করা হয়েছে) ---
  static final String forgotPassword = "$_api/forgot-password";
  static final String verifyResetOtp = "$_api/verify-reset-otp";
  static final String resetPassword = "$_api/reset-password";
  static final String resendForgotPasswordOtp = "$_api/resend-forgot-password-otp";








  // --- User Activity (Withdraw & Deposit) ---
  static const String withdrawRequest = "$_api/user/withdraw/request";
  static const String withdrawHistory = "$_api/user/withdraw/history";
  static const String depositRequest = "$_api/user/deposit/request";
  static const String depositHistory = "$_api/user/deposit/history";



  static const String leaderboard = "$_api/leaderboard";

  // --- Application Routes ---
  static const String uddoktaApply = "$_api/user/uddokta/apply";
  static const String uddoktaHistory = "$_api/user/uddokta/my-history";
  static const String secureOrderStore = "$_api/user/secure-order/store";
  static const String secureOrderHistory = "$_api/user/admin/secure-orders"; // আপনার রাউট অনুযায়ী

  // --- Admin Management Routes ---
  // Withdraw
  static const String adminAllWithdraws = "$_api/admin/withdraws/all";
  static String adminUpdateWithdrawStatus(int id) => "$_api/admin/withdraw/update-status/$id";

  // Deposit
  static const String adminAllDeposits = "$_api/admin/deposits/all";
  static String adminUpdateDepositStatus(int id) => "$_api/admin/deposit/update-status/$id";

  // Orders
  static String adminUpdateOrderStatus(int id) => "$_api/admin/secure-orders/$id/update";
}