import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class VoucherScreen extends StatelessWidget {
  const VoucherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Voucher Ternak'),
        backgroundColor: AppColors.surface,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.confirmation_number_outlined,
                size: 56,
                color: AppColors.secondary,
              ),
              const SizedBox(height: 16),
              Text(
                'Belum ada voucher',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              const Text(
                'Voucher serah terima akan tersedia setelah pesanan dan pembayaran terhubung. Kode demo tidak dapat digunakan untuk transaksi.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () =>
                    Navigator.pushNamed(context, AppRoutes.pesanan),
                icon: const Icon(Icons.receipt_long_outlined),
                label: const Text('Lihat pesanan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
