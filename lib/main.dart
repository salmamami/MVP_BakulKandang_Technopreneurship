import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:bakul_kandang_app/features/catalog/beranda_screen.dart';
import 'package:bakul_kandang_app/features/catalog/detail_ternak_screen.dart';
import 'package:bakul_kandang_app/features/farmer/dashboard_peternak_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

const _firebaseApiKey = String.fromEnvironment('FIREBASE_API_KEY');
const _firebaseAppId = String.fromEnvironment('FIREBASE_APP_ID');
const _firebaseMessagingSenderId =
    String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID');
const _firebaseProjectId = String.fromEnvironment('FIREBASE_PROJECT_ID');
const _firebaseStorageBucket =
    String.fromEnvironment('FIREBASE_STORAGE_BUCKET');

bool get _hasFirebaseConfiguration =>
    _firebaseApiKey.isNotEmpty &&
    _firebaseAppId.isNotEmpty &&
    _firebaseMessagingSenderId.isNotEmpty &&
    _firebaseProjectId.isNotEmpty;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!_hasFirebaseConfiguration) {
    runApp(const BakulKandangApp());
    return;
  }

  try {
    await Firebase.initializeApp(
      options: FirebaseOptions(
        apiKey: _firebaseApiKey,
        appId: _firebaseAppId,
        messagingSenderId: _firebaseMessagingSenderId,
        projectId: _firebaseProjectId,
        storageBucket:
            _firebaseStorageBucket.isEmpty ? null : _firebaseStorageBucket,
      ),
    );
    runApp(const BakulKandangApp(firebaseConfigured: true));
  } on FirebaseException catch (error) {
    runApp(BakulKandangApp(firebaseError: error.message ?? error.code));
  }
}

class BakulKandangApp extends StatelessWidget {
  const BakulKandangApp({
    super.key,
    this.firebaseConfigured = false,
    this.firebaseError,
  });

  final bool firebaseConfigured;
  final String? firebaseError;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bakul Kandang',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: firebaseConfigured
          ? const BerandaScreen()
          : _FirebaseSetupScreen(error: firebaseError),
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoutes.beranda:
            return MaterialPageRoute(
              builder: (_) => const BerandaScreen(),
            );
          case AppRoutes.detail:
            return MaterialPageRoute(
              builder: (_) => const DetailTernakScreen(),
              settings: settings,
            );
          case AppRoutes.dashboardPeternak:
            return MaterialPageRoute(
              builder: (_) => const DashboardPeternakScreen(),
            );
          case AppRoutes.checkout:
          case AppRoutes.pembayaranDp:
            return _placeholderRoute(settings, 'Checkout');
          case AppRoutes.pesanan:
            return _placeholderRoute(settings, 'Pesanan');
          case AppRoutes.voucher:
          case AppRoutes.scanVoucher:
            return _placeholderRoute(settings, 'Voucher');
          case AppRoutes.chat:
            return _placeholderRoute(settings, 'Chat');
          case AppRoutes.akun:
            return _placeholderRoute(settings, 'Akun');
          case AppRoutes.login:
          case AppRoutes.registrasi:
            return _placeholderRoute(settings, 'Akun');
          default:
            return _placeholderRoute(settings, 'Halaman');
        }
      },
    );
  }

  MaterialPageRoute<void> _placeholderRoute(
    RouteSettings settings,
    String title,
  ) {
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => _FeaturePlaceholderScreen(title: title),
    );
  }
}

class _FirebaseSetupScreen extends StatelessWidget {
  const _FirebaseSetupScreen({this.error});

  final String? error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bakul Kandang')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            error == null
                ? 'Konfigurasi Firebase belum tersedia. Salin firebase_config.example.json menjadi firebase_config.json, isi konfigurasi Firebase, lalu jalankan aplikasi dengan --dart-define-from-file=firebase_config.json.'
                : 'Firebase gagal diinisialisasi: $error',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

class _FeaturePlaceholderScreen extends StatelessWidget {
  const _FeaturePlaceholderScreen({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            'Halaman $title belum tersedia pada bagian katalog ini.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
