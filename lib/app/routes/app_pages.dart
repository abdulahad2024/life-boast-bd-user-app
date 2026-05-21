import 'package:get/get.dart';

import '../modules/auth/edit_profile/bindings/edit_profile_binding.dart';
import '../modules/auth/edit_profile/views/edit_profile_view.dart';
import '../modules/auth/login/bindings/login_binding.dart';
import '../modules/auth/login/views/login_view.dart';
import '../modules/auth/profile/bindings/profile_binding.dart';
import '../modules/auth/profile/views/profile_view.dart';
import '../modules/auth/profile_view/bindings/profile_view_binding.dart';
import '../modules/auth/profile_view/views/profile_view_view.dart';
import '../modules/auth/signup/bindings/signup_binding.dart';
import '../modules/auth/signup/views/signup_view.dart';
import '../modules/auth/splash/bindings/splash_binding.dart';
import '../modules/auth/splash/views/splash_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/main/job/bindings/job_binding.dart';
import '../modules/main/job/views/job_view.dart';
import '../modules/main/main/bindings/main_binding.dart';
import '../modules/main/main/views/main_view.dart';
import '../modules/main/reselling/bindings/reselling_binding.dart';
import '../modules/main/reselling/views/reselling_view.dart';
import '../modules/password/change_password/bindings/change_password_binding.dart';
import '../modules/password/change_password/views/change_password_view.dart';
import '../modules/password/reset_password/bindings/reset_password_binding.dart';
import '../modules/password/reset_password/views/reset_password_view.dart';
import '../modules/password/send_otp/bindings/send_otp_binding.dart';
import '../modules/password/send_otp/views/send_otp_view.dart';
import '../modules/password/verify_otp/bindings/verify_otp_binding.dart';
import '../modules/password/verify_otp/views/verify_otp_view.dart';
import '../modules/serviceSub/customize_order/bindings/customize_order_binding.dart';
import '../modules/serviceSub/customize_order/views/customize_order_view.dart';
import '../modules/serviceSub/customize_uddokta/bindings/customize_uddokta_binding.dart';
import '../modules/serviceSub/customize_uddokta/views/customize_uddokta_view.dart';
import '../modules/serviceSub/my_network/bindings/my_network_binding.dart';
import '../modules/serviceSub/my_network/views/my_network_view.dart';
import '../modules/serviceSub/ranking/bindings/ranking_binding.dart';
import '../modules/serviceSub/ranking/views/ranking_view.dart';
import '../modules/serviceSub/two_secure_order/bindings/two_secure_order_binding.dart';
import '../modules/serviceSub/two_secure_order/views/two_secure_order_view.dart';
import '../modules/serviceSub/two_uddokta/bindings/two_uddokta_binding.dart';
import '../modules/serviceSub/two_uddokta/views/two_uddokta_view.dart';
import '../modules/serviceSub/uddokta_apply/bindings/uddokta_apply_binding.dart';
import '../modules/serviceSub/uddokta_apply/views/uddokta_apply_view.dart';
import '../modules/services/digital_services/bindings/digital_services_binding.dart';
import '../modules/services/digital_services/views/digital_services_view.dart';
import '../modules/services/secure_order/bindings/secure_order_binding.dart';
import '../modules/services/secure_order/views/secure_order_view.dart';
import '../modules/services/udokkta_zones/bindings/udokkta_zones_binding.dart';
import '../modules/services/udokkta_zones/views/udokkta_zones_view.dart';
import '../modules/settings/support/bindings/support_binding.dart';
import '../modules/settings/support/views/support_view.dart';
import '../modules/wallets/add_balance/bindings/add_balance_binding.dart';
import '../modules/wallets/add_balance/views/add_balance_view.dart';
import '../modules/wallets/deposit_history/bindings/deposit_history_binding.dart';
import '../modules/wallets/deposit_history/views/deposit_history_view.dart';
import '../modules/wallets/earning_history/bindings/earning_history_binding.dart';
import '../modules/wallets/earning_history/views/earning_history_view.dart';
import '../modules/wallets/earning_view/bindings/earning_view_binding.dart';
import '../modules/wallets/earning_view/views/earning_view_view.dart';
import '../modules/wallets/wallet/bindings/wallet_binding.dart';
import '../modules/wallets/wallet/views/wallet_view.dart';
import '../modules/wallets/withdraw/bindings/withdraw_binding.dart';
import '../modules/wallets/withdraw/views/withdraw_view.dart';
import '../modules/wallets/withdraw_history/bindings/withdraw_history_binding.dart';
import '../modules/wallets/withdraw_history/views/withdraw_history_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.SIGNUP,
      page: () => const SignupView(),
      binding: SignupBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.EDIT_PROFILE,
      page: () => const EditProfileView(),
      binding: EditProfileBinding(),
    ),
    GetPage(
      name: _Paths.MAIN,
      page: () => const MainView(),
      binding: MainBinding(),
      children: [
        GetPage(
          name: _Paths.RESELLING,
          page: () => const ResellingView(),
          binding: ResellingBinding(),
        ),
        GetPage(
          name: _Paths.JOB,
          page: () => const JobView(),
          binding: JobBinding(),
        ),
      ],
    ),
    GetPage(
      name: _Paths.WALLET,
      page: () => const WalletView(),
      binding: WalletBinding(),
    ),
    GetPage(
      name: _Paths.ADD_BALANCE,
      page: () => const AddBalanceView(),
      binding: AddBalanceBinding(),
    ),
    GetPage(
      name: _Paths.WITHDRAW,
      page: () => const WithdrawView(),
      binding: WithdrawBinding(),
    ),
    GetPage(
      name: _Paths.WITHDRAW_HISTORY,
      page: () => const WithdrawHistoryView(),
      binding: WithdrawHistoryBinding(),
    ),
    GetPage(
      name: _Paths.DEPOSIT_HISTORY,
      page: () => const DepositHistoryView(),
      binding: DepositHistoryBinding(),
    ),
    GetPage(
      name: _Paths.SECURE_ORDER,
      page: () => const SecureOrderView(),
      binding: SecureOrderBinding(),
    ),
    GetPage(
      name: _Paths.DIGITAL_SERVICES,
      page: () => const DigitalServicesView(),
      binding: DigitalServicesBinding(),
    ),
    GetPage(
      name: _Paths.UDOKKTA_ZONES,
      page: () => const UdokktaZonesView(),
      binding: UdokktaZonesBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE_VIEW,
      page: () => const ProfileViewView(),
      binding: ProfileViewBinding(),
    ),
    GetPage(
      name: _Paths.UDDOKTA_APPLY,
      page: () => const UddoktaApplyView(),
      binding: UddoktaApplyBinding(),
    ),
    GetPage(
      name: _Paths.CHANGE_PASSWORD,
      page: () => const ChangePasswordView(),
      binding: ChangePasswordBinding(),
    ),
    GetPage(
      name: _Paths.SEND_OTP,
      page: () => const SendOtpView(),
      binding: SendOtpBinding(),
    ),
    GetPage(
      name: _Paths.VERIFY_OTP,
      page: () => const VerifyOtpView(),
      binding: VerifyOtpBinding(),
    ),
    GetPage(
      name: _Paths.RESET_PASSWORD,
      page: () => const ResetPasswordView(),
      binding: ResetPasswordBinding(),
    ),
    GetPage(
      name: _Paths.RANKING,
      page: () => const RankingView(),
      binding: RankingBinding(),
    ),
    GetPage(
      name: _Paths.MY_NETWORK,
      page: () => const MyNetworkView(),
      binding: MyNetworkBinding(),
    ),
    GetPage(
      name: _Paths.SUPPORT,
      page: () => const SupportView(),
      binding: SupportBinding(),
    ),
    GetPage(
      name: _Paths.CUSTOMIZE_ORDER,
      page: () => const CustomizeOrderView(),
      binding: CustomizeOrderBinding(),
    ),
    GetPage(
      name: _Paths.TWO_SECURE_ORDER,
      page: () => const TwoSecureOrderView(),
      binding: TwoSecureOrderBinding(),
    ),
    GetPage(
      name: _Paths.TWO_UDDOKTA,
      page: () => const TwoUddoktaView(),
      binding: TwoUddoktaBinding(),
    ),
    GetPage(
      name: _Paths.CUSTOMIZE_UDDOKTA,
      page: () => const CustomizeUddoktaView(),
      binding: CustomizeUddoktaBinding(),
    ),
    GetPage(
      name: _Paths.EARNING_HISTORY,
      page: () => const EarningHistoryView(),
      binding: EarningHistoryBinding(),
    ),
    GetPage(
      name: _Paths.EARNING_VIEW,
      page: () => const EarningViewView(),
      binding: EarningViewBinding(),
    ),
  ];
}
