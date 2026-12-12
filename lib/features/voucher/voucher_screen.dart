import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

class VoucherScreen extends StatelessWidget {
  const VoucherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Voucher Ternak'),
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        children: [
          // Status banner
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.secondary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.hourglass_top, size: 14, color: AppColors.secondary),
                      SizedBox(width: 6),
                      Text('Menunggu Pelunasan (H-1)',
                          style: TextStyle(fontSize: 10, color: AppColors.secondary)),
                    ],
                  ),
                ),
                const Spacer(),
                Text('#BK-2024-089',
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Voucher Serah Terima Ternak',
                    style: Theme.of(context).textTheme.headlineLarge),
                const SizedBox(height: 4),
                Text('Bukti sah klaim dan inspeksi fisik langsung di kandang mitra',
                    style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Ticket
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                // Upper ticket: QR + code
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.verified, size: 14, color: AppColors.primary),
                            SizedBox(width: 4),
                            Text('Bakul Kandang Garansi Terverifikasi',
                                style: TextStyle(
                                    fontSize: 10, color: AppColors.primary)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: QrImageView(
                          data: 'BK-ETW-9842-XP8',
                          version: QrVersions.auto,
                          size: 160,
                          backgroundColor: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text('Kode Unik Serah Terima',
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(color: AppColors.onSurfaceVariant)),
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceContainer,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text('BK-ETW-9842-XP8',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.primary,
                                    letterSpacing: 1)),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(Icons.content_copy,
                                color: AppColors.primary, size: 20),
                            onPressed: () => _salin(context, 'BK-ETW-9842-XP8'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text('Tunjukkan QR code atau sebutkan kode unik ini kepada peternak saat verifikasi fisik hewan di kandang.',
                          style: Theme.of(context).textTheme.bodySmall,
                          textAlign: TextAlign.center),
                    ],
                  ),
                ),

                // Perforated divider
                const SizedBox(height: 4),
                Container(
                  height: 24,
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  child: Row(
                    children: List.generate(16, (index) => const Expanded(child: Divider(height: 1, color: AppColors.outlineVariant))),
                  ),
                ),

                // Lower ticket: animal summary
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.pets, color: AppColors.secondary, size: 32),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Kambing Etawa Super',
                                style: Theme.of(context).textTheme.labelSmall
                                    ?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 2),
                            Text('PE Ras Kaligesing Jantan Super',
                                style: Theme.of(context).textTheme.titleSmall
                                    ?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: const [
                                _VoucherChip(label: '48 kg'),
                                _VoucherChip(label: 'Poel 2 (1,5 Thn)'),
                                _VoucherChip(label: 'Jantan', color: AppColors.primary),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.storefront,
                                    size: 14, color: AppColors.primary),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text('Menoreh Farm (H. Dedi)',
                                      style: Theme.of(context).textTheme.bodySmall,
                                      overflow: TextOverflow.ellipsis),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Jadwal & lokasi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Jadwal & Titik Penjemputan',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 2),
                const Text('Kalibawang, Kulon Progo',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      _JadwalRow(
                          icon: Icons.calendar_month,
                          label: 'Waktu Serah Terima',
                          value: 'Kamis, 24 Oktober 2024',
                          detail: 'Slot Pagi: 07.00 - 10.00 WIB (Suhu Ideal Ternak)'),
                      const Divider(height: 24),
                      _JadwalRow(
                          icon: Icons.local_shipping,
                          label: 'Metode Pengambilan',
                          value: 'Jemput Mandiri di Kandang Mitra'),
                      const Divider(height: 24),
                      _JadwalRow(
                          icon: Icons.location_on,
                          label: 'Lokasi Kandang',
                          value: 'Kandang Menoreh Farm Utama'),
                      const Divider(height: 24),
                      _JadwalRow(
                          icon: Icons.vpn_key,
                          label: 'Kode Voucher',
                          value: 'BK-ETW-9842-XP8'),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _info(context, 'Kandang Menoreh Farm, Kalibawang, Kulon Progo'),
                        icon: const Icon(Icons.directions, size: 18),
                        label: const Text('Buka Peta'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.pushNamed(context, AppRoutes.chat),
                        icon: const Icon(Icons.phone, size: 18),
                        label: const Text('Kontak Mitra'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Pembayaran & escrow
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Rincian Pembayaran & Escrow',
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      _PembayaranRow(
                          label: 'Uang Muka (DP 80%)',
                          value: 'Rp 3.292.000',
                          icon: Icons.check_circle,
                          iconColor: AppColors.primary),
                      _PembayaranRow(
                          label: 'Pelunasan Akhir (20%)',
                          value: 'Rp 823.000',
                          icon: Icons.pending,
                          iconColor: AppColors.secondary),
                      const Divider(height: 24),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainerLow,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text('Total Nilai Lelang',
                                  style: Theme.of(context).textTheme.titleSmall
                                      ?.copyWith(fontWeight: FontWeight.bold)),
                            ),
                            const SizedBox(width: 8),
                            Text('Rp 4.115.000',
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceContainer,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.security,
                                size: 18, color: AppColors.primary),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Rekening Bersama Bakul Kandang',
                                      style: const TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primary)),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Batas pelunasan: Rabu, 23 Okt 2024 pukul 18.00 WIB. Dana pelunasan disimpan aman di sistem escrow dan baru diteruskan ke peternak setelah Anda menandatangani BAST fisik saat penjemputan.',
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Checklist
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.fact_check, size: 18, color: AppColors.secondary),
                      const SizedBox(width: 8),
                      Text('Prosedur Serah Terima di Lokasi',
                          style: Theme.of(context).textTheme.titleSmall
                              ?.copyWith(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ...['Cek kesesuaian fisik: poel gigi (2 gigi seri dewasa) & keaktifan kambing.',
                      'Timbang ulang bobot hidup bersama mitra menggunakan timbangan gantung kandang.',
                      'Scan QR code ini bersama peternak untuk mengonfirmasi penyerahan hewan.']
                      .map((item) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              children: [
                                Text('• ', style: Theme.of(context).textTheme.bodySmall),
                                Expanded(
                                  child: Text(item,
                                      style: Theme.of(context).textTheme.bodySmall),
                                ),
                              ],
                            ),
                          ))
                      .toList(),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Bottom bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface.withOpacity(0.95),
              border: const Border(top: BorderSide(color: AppColors.outlineVariant)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.download, size: 22),
                  onPressed: () => _info(context, 'Bukti voucher disimpan di perangkat ini'),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.pembayaranDp),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.account_balance_wallet, size: 18),
                        SizedBox(width: 8),
                        Text('Lunasi 20% (Rp 823.000)'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void _salin(BuildContext context, String teks) {
  Clipboard.setData(ClipboardData(text: teks));
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$teks disalin')));
}

void _info(BuildContext context, String pesan) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
}

class _VoucherChip extends StatelessWidget {
  final String label;
  final Color? color;

  const _VoucherChip({required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: (color ?? AppColors.primary).withOpacity(0.15),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label,
          style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: color ?? AppColors.primary)),
    );
  }
}

class _JadwalRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String? detail;

  const _JadwalRow({
    required this.icon,
    required this.label,
    required this.value,
    this.detail,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
                Text(value,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.bold)),
                if (detail != null)
                  Text(detail!,
                      style: const TextStyle(fontSize: 10, color: AppColors.secondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PembayaranRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color iconColor;

  const _PembayaranRow({
    required this.label,
    required this.value,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 16, color: iconColor),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(fontSize: 12, color: AppColors.onSurfaceVariant)),
                Text(value,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
