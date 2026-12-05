import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class ScanVoucherScreen extends StatelessWidget {
  const ScanVoucherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Verifikasi serah terima'),
        backgroundColor: AppColors.surface,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.qr_code_scanner,
                size: 56,
                color: AppColors.secondary,
              ),
              const SizedBox(height: 16),
              Text(
                'Verifikasi QR belum tersedia',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              const Text(
                'Pemindaian belum terhubung ke validasi voucher. Tidak ada serah terima atau pencairan dana yang akan diproses dari layar ini.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () => Navigator.pushNamed(
                  context,
                  AppRoutes.dashboardPeternak,
                ),
                icon: const Icon(Icons.dashboard_outlined),
                label: const Text('Kembali ke dashboard peternak'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
