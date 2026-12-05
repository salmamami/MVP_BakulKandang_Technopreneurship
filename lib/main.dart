import 'package:bakul_kandang_app/core/theme/app_theme.dart';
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
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyBnbTU_-rEO_Hi0hFrRFwdZAMZB3EMV6oM',
        appId: '1:1026781845354:android:50609818c515bc9c1e7713',
        messagingSenderId: '1026781845354',
        projectId: 'bakulkandang-3840c',
        storageBucket: 'bakulkandang-3840c.firebasestorage.app',
      ),
    );
  } else {
    await Firebase.initializeApp();
  }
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
            return MaterialPageRoute(builder: (_) => const LoginScreen());
          case AppRoutes.registrasi:
            return MaterialPageRoute(builder: (_) => const RegistrasiScreen());
          case AppRoutes.beranda:
            return MaterialPageRoute(builder: (_) => const BerandaScreen());
          case AppRoutes.detail:
            return MaterialPageRoute(
                builder: (_) => const DetailTernakScreen());
          case AppRoutes.checkout:
            return MaterialPageRoute(builder: (_) => const CheckoutScreen());
          case AppRoutes.pembayaranDp:
            return MaterialPageRoute(
                builder: (_) => const PembayaranDpScreen());
          case AppRoutes.voucher:
            return MaterialPageRoute(builder: (_) => const VoucherScreen());
          case AppRoutes.scanVoucher:
            return MaterialPageRoute(builder: (_) => const ScanVoucherScreen());
          case AppRoutes.dashboardPeternak:
            return MaterialPageRoute(
                builder: (_) => const DashboardPeternakScreen());
          case AppRoutes.pesanan:
            return MaterialPageRoute(builder: (_) => const PesananScreen());
          case AppRoutes.chat:
            return MaterialPageRoute(builder: (_) => const ChatScreen());
          case AppRoutes.akun:
            return MaterialPageRoute(builder: (_) => const AkunScreen());
          default:
            return MaterialPageRoute(builder: (_) => const LoginScreen());
        }
      },
    );
  }
}
