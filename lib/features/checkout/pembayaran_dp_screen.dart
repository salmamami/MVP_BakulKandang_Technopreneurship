import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PembayaranDpScreen extends StatelessWidget {
  const PembayaranDpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    final data = arguments is Map
        ? Map<String, dynamic>.from(arguments)
        : <String, dynamic>{};
    final nama = _value(data['nama'], 'Ternak');
    final harga = _price(data['harga']);
    final dp = _price(data['dp'] ?? (harga * 80 ~/ 100));
    final metode = data['metodeSerahTerima'] == 'pickup'
        ? 'Jemput di kandang'
        : 'Diantar ke alamat';

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Informasi pembayaran'),
        backgroundColor: AppColors.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const Icon(
                  Icons.credit_card_off_outlined,
                  size: 48,
                  color: AppColors.secondary,
                ),
                const SizedBox(height: 12),
                Text(
                  'Pembayaran belum tersedia',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Metode pembayaran belum terhubung. Tidak ada pesanan atau transaksi yang dibuat, dan jangan transfer ke nomor rekening dari materi demo.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ringkasan pilihan',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                _SummaryRow(label: 'Ternak', value: nama),
                _SummaryRow(label: 'Metode serah terima', value: metode),
                if (data['tanggalJadwal'] != null)
                  _SummaryRow(
                    label: 'Tanggal',
                    value: data['tanggalJadwal'].toString(),
                  ),
                if (data['slotJadwal'] != null)
                  _SummaryRow(
                    label: 'Waktu',
                    value: data['slotJadwal'].toString(),
                  ),
                const Divider(height: 24),
                _SummaryRow(label: 'Harga ternak', value: _formatPrice(harga)),
                _SummaryRow(
                    label: 'Estimasi DP (80%)', value: _formatPrice(dp)),
                const SizedBox(height: 8),
                Text(
                  'Nominal akhir, termasuk ongkos kirim, perlu dikonfirmasi sebelum transaksi.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            label: const Text('Kembali ke checkout'),
          ),
        ],
      ),
    );
  }

  static String _value(dynamic value, String fallback) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? fallback : text;
  }

  static int _price(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static String _formatPrice(int price) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(price);
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Text(label)),
          const SizedBox(width: 12),
          Flexible(
            child: Text(value, textAlign: TextAlign.end),
          ),
        ],
      ),
    );
  }
}
