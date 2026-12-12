import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:bakul_kandang_app/firebase_options.dart';
import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/features/auth/login_screen.dart';
import 'package:bakul_kandang_app/features/auth/registrasi_screen.dart';
import 'package:bakul_kandang_app/features/catalog/beranda_screen.dart';
import 'package:bakul_kandang_app/features/catalog/detail_ternak_screen.dart';
import 'package:bakul_kandang_app/features/checkout/checkout_screen.dart';
import 'package:bakul_kandang_app/features/checkout/pembayaran_dp_screen.dart';
import 'package:bakul_kandang_app/features/voucher/voucher_screen.dart';
import 'package:bakul_kandang_app/features/voucher/scan_voucher_screen.dart';
import 'package:bakul_kandang_app/features/farmer/dashboard_peternak_screen.dart';
import 'package:bakul_kandang_app/features/pesanan/pesanan_screen.dart';
import 'package:bakul_kandang_app/features/chat/chat_screen.dart';
import 'package:bakul_kandang_app/features/akun/akun_screen.dart';
import 'package:bakul_kandang_app/features/admin/admin_dashboard_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bakul Kandang',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      initialRoute: AppRoutes.login,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoutes.login:
            return MaterialPageRoute(settings: settings, builder: (_) => const LoginScreen());
          case AppRoutes.registrasi:
            return MaterialPageRoute(settings: settings, builder: (_) => const RegistrasiScreen());
          case AppRoutes.beranda:
            return MaterialPageRoute(settings: settings, builder: (_) => const BerandaScreen());
          case AppRoutes.detail:
            return MaterialPageRoute(settings: settings, builder: (_) => const DetailTernakScreen());
          case AppRoutes.checkout:
            return MaterialPageRoute(settings: settings, builder: (_) => const CheckoutScreen());
          case AppRoutes.pembayaranDp:
            return MaterialPageRoute(settings: settings, builder: (_) => const PembayaranDpScreen());
          case AppRoutes.voucher:
            return MaterialPageRoute(settings: settings, builder: (_) => const VoucherScreen());
          case AppRoutes.scanVoucher:
            return MaterialPageRoute(settings: settings, builder: (_) => const ScanVoucherScreen());
          case AppRoutes.dashboardPeternak:
            return MaterialPageRoute(settings: settings, builder: (_) => const DashboardPeternakScreen());
          case AppRoutes.pesanan:
            return MaterialPageRoute(settings: settings, builder: (_) => const PesananScreen());
          case AppRoutes.chat:
            return MaterialPageRoute(settings: settings, builder: (_) => const ChatScreen());
          case AppRoutes.akun:
            return MaterialPageRoute(settings: settings, builder: (_) => const AkunScreen());
          case AppRoutes.admin:
            return MaterialPageRoute(settings: settings, builder: (_) => const AdminDashboardScreen());
          default:
            return MaterialPageRoute(settings: settings, builder: (_) => const LoginScreen());
        }
      },
    );
  }
}
