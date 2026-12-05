import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:bakul_kandang_app/features/checkout/pembayaran_dp_screen.dart';
import 'package:flutter/material.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _metode = 'delivery'; // delivery or pickup
  String _tanggal = 'Kamis, 24 Okt 2024';
  String _slot = 'Pagi (07.00 - 10.00 WIB)';

  int _hargaTernak = 3850000;
  int _ongkir = 250000;
  int _biayaLayanan = 15000;

  int get _total => _hargaTernak + _ongkir + _biayaLayanan;
  int get _dp => (_total * 80) ~/ 100;
  int get _sisa => _total - _dp;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Checkout & Pembayaran'),
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Order summary
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Ringkasan ternak
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text('Kambing PE Kaligesing',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary)),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text('Lot #BK-2024-089',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.onSurfaceVariant)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                color: AppColors.surfaceContainer,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.pets,
                                  color: AppColors.secondary, size: 32),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Kambing PE Ras Kaligesing Jantan Super',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(fontWeight: FontWeight.bold)),
                                  Row(
                                    children: [
                                      _Chip(label: '48 kg'),
                                      const SizedBox(width: 6),
                                      _Chip(label: 'Poel 2'),
                                      const SizedBox(width: 6),
                                      _Chip(label: 'Jantan'),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(Icons.verified,
                                size: 16, color: AppColors.primary),
                            const SizedBox(width: 6),
                            Text('Sertifikasi SKKH',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(color: AppColors.primary)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.agriculture,
                                size: 16, color: AppColors.secondary),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text('Menoreh Farm (H. Dedi Sutrisno)',
                                  style: Theme.of(context).textTheme.labelMedium),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text('Terpercaya',
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Metode serah terima
                  _SectionHeader(
                      title: 'Metode Serah Terima',
                      subtitle: 'Pilih cara pengiriman atau penjemputan ternak'),
                  const SizedBox(height: 12),
                  _MetodeOpsi(
                    title: 'Diantar Armada Khusus',
                    subtitle:
                        'Mobil pick-up beratap, sekat kayu aman, pendampingan vitamin anti-stres & surat SKKH resmi.',
                    price: 'Rp 250.000',
                    badge: 'Rekomendasi Aman',
                    badgeColor: AppColors.tertiary,
                    isSelected: _metode == 'delivery',
                    onTap: () => setState(() => _metode = 'delivery'),
                  ),
                  const SizedBox(height: 8),
                  _MetodeOpsi(
                    title: 'Jemput Mandiri di Kandang',
                    subtitle:
                        'Ambil langsung di Menoreh Farm, Kalibawang, Kulon Progo. Wajib membawa tali ikat dan armada beratap.',
                    price: 'Gratis (Rp 0)',
                    badge: null,
                    isSelected: _metode == 'pickup',
                    onTap: () => setState(() => _metode = 'pickup'),
                  ),

                  if (_metode == 'delivery') ...[
                    const SizedBox(height: 16),
                    // Alamat
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLowest,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.local_shipping,
                                      size: 18, color: AppColors.primary),
                                  const SizedBox(width: 8),
                                  Text('Alamat Pengantaran Ternak',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(fontWeight: FontWeight.bold)),
                                ],
                              ),
                              TextButton(
                                onPressed: () {},
                                child: const Text('Ubah Alamat'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text('Pak Joko Santoso',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                          Text('(+62 812-3456-7890)',
                              style: Theme.of(context).textTheme.bodySmall),
                          const SizedBox(height: 4),
                          Text(
                              'Jl. Kaliurang KM 9.2, Sinduharjo, Ngaglik, Kab. Sleman, D.I. Yogyakarta 55581',
                              style: Theme.of(context).textTheme.bodySmall),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.secondary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.straighten, size: 12, color: AppColors.secondary),
                                SizedBox(width: 4),
                                Text('Estimasi 35 km dari kandang peternak',
                                    style: TextStyle(fontSize: 10, color: AppColors.secondary)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 16),

                  // Jadwal
                  _SectionHeader(
                      title: 'Jadwal Serah Terima',
                      subtitle: 'Pilih waktu penjemputan atau pengantaran ternak'),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 90,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _TanggalChip(
                          hari: 'Kamis',
                          tanggal: '24 Okt',
                          status: 'Terpilih',
                          isSelected: true,
                        ),
                        const SizedBox(width: 8),
                        _TanggalChip(
                          hari: 'Jumat',
                          tanggal: '25 Okt',
                          status: 'Tersedia',
                          isSelected: false,
                        ),
                        const SizedBox(width: 8),
                        _TanggalChip(
                          hari: 'Sabtu',
                          tanggal: '26 Okt',
                          status: 'Tersedia',
                          isSelected: false,
                        ),
                        const SizedBox(width: 8),
                        _TanggalChip(
                          hari: 'Minggu',
                          tanggal: '27 Okt',
                          status: 'Tersedia',
                          isSelected: false,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _SlotPill(
                          label: 'Pagi Hari',
                          waktu: '07.00 - 10.00 WIB',
                          keterangan: 'Udara Sejuk (Disarankan)',
                          isSelected: true),
                      const SizedBox(width: 8),
                      _SlotPill(
                          label: 'Sore Hari',
                          waktu: '15.30 - 18.00 WIB',
                          keterangan: 'Menjelang Senja',
                          isSelected: false),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.eco, size: 20, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Waktu pengantaran disesuaikan suhu sejuk pagi/sore hari demi menjaga stamina dan meminimalkan stres ternak selama perjalanan.',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Metode pembayaran
                  _SectionHeader(
                      title: 'Metode Pembayaran',
                      subtitle: 'Hanya bank resmi via Virtual Account'),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 32,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceContainer,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Center(child: Text('MANDIRI',
                              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary))),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text('Mandiri Virtual Account',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(fontWeight: FontWeight.bold)),
                                  const SizedBox(width: 6),
                                  const Icon(Icons.check_circle,
                                      size: 14, color: AppColors.primary),
                                ],
                              ),
                              Text('Verifikasi otomatis 24 jam bebas antre',
                                  style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right,
                            color: AppColors.outlineVariant),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Rincian pembayaran
                  _SectionHeader(title: 'Rincian Pembayaran'),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        _RincianRow(label: 'Harga Ternak (1 ekor)', value: 'Rp 3.850.000'),
                        _RincianRow(label: 'Ongkos Kirim Khusus Ternak (35 km)', value: 'Rp 250.000'),
                        _RincianRow(label: 'Biaya Layanan & Asuransi Hewan', value: 'Rp 15.000'),
                        const Divider(height: 24),
                        _RincianRow(
                          label: 'Total Biaya Transaksi',
                          value: 'Rp ${_total.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})(?!\d))'), (m) => '${m[1]}.')}',
                          isBold: true,
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.payments,
                                  size: 20, color: AppColors.primary),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text('Skema Bertahap (Escrow)',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall
                                                ?.copyWith(fontWeight: FontWeight.bold)),
                                        const SizedBox(width: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: AppColors.primary,
                                            borderRadius: BorderRadius.circular(6),
                                          ),
                                          child: const Text('80% / 20%',
                                              style: TextStyle(fontSize: 10, color: Colors.white)),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    _SkemaRow(label: 'Uang Muka (DP 80%)', value: 'Rp ${_dp.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})(?!\d))'), (m) => '${m[1]}.')}', isNow: true),
                                    _SkemaRow(label: 'Sisa Pelunasan (20%)', value: 'Rp ${_sisa.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})(?!\d))'), (m) => '${m[1]}.')}', isNow: false),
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

                  // Jaminan
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.security,
                              size: 20, color: AppColors.primary),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Jaminan Rekening Bersama (Escrow)',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleSmall
                                      ?.copyWith(fontWeight: FontWeight.bold)),
                              Text('Dana DP disimpan aman di rekening penjamin. Peternak hanya menerima setelah ternak tiba sehat dan lolos verifikasi.',
                                  style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),

          // Sticky bottom bar
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surface.withOpacity(0.95),
              border: const Border(top: BorderSide(color: AppColors.outlineVariant)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Total Bayar DP (80%)',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(color: AppColors.onSurfaceVariant)),
                          const SizedBox(height: 2),
                          Text('Rp ${_dp.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})(?!\d))'), (m) => '${m[1]}.')}',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
                          Text('Sisa Rp ${_sisa.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})(?!\d))'), (m) => '${m[1]}.')} (H-1 Kirim)',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(color: AppColors.secondary)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    SizedBox(
                      width: 180,
                      height: 44,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, AppRoutes.pembayaranDp);
                        },
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.lock, size: 18),
                            SizedBox(width: 6),
                            Text('Bayar DP'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const _SectionHeader({required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (subtitle != null)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.bold)),
                Text(subtitle!,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: AppColors.onSurfaceVariant)),
              ],
            ),
          )
        else
          Text(title,
              style: Theme.of(context).textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.bold)),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  const _Chip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(label,
          style: const TextStyle(fontSize: 10, color: AppColors.onSurfaceVariant)),
    );
  }
}

class _MetodeOpsi extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;
  final String? badge;
  final Color? badgeColor;
  final bool isSelected;
  final VoidCallback onTap;

  const _MetodeOpsi({
    required this.title,
    required this.subtitle,
    required this.price,
    this.badge,
    this.badgeColor,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.surfaceContainerLowest : AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(title,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                          if (badge != null) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: (badgeColor ?? AppColors.tertiary).withOpacity(0.15),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(badge!,
                                  style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: badgeColor ?? AppColors.tertiary)),
                            ),
                          ],
                        ],
                      ),
                      Text(subtitle,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppColors.onSurfaceVariant)),
                    ],
                  ),
                ),
                Text(price,
                    style: Theme.of(context).textTheme.titleSmall
                        ?.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TanggalChip extends StatelessWidget {
  final String hari;
  final String tanggal;
  final String status;
  final bool isSelected;

  const _TanggalChip({
    required this.hari,
    required this.tanggal,
    required this.status,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 76,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isSelected ? AppColors.primary : AppColors.outlineVariant,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(hari,
              style: TextStyle(
                  fontSize: 11,
                  color: isSelected ? Colors.white : AppColors.onSurfaceVariant)),
          const SizedBox(height: 2),
          Text(tanggal,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? Colors.white : AppColors.onSurface)),
          const SizedBox(height: 2),
          Text(status,
              style: TextStyle(
                  fontSize: 9,
                  color: isSelected
                      ? Colors.white.withOpacity(0.8)
                      : AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _SlotPill extends StatelessWidget {
  final String label;
  final String waktu;
  final String keterangan;
  final bool isSelected;

  const _SlotPill({
    required this.label,
    required this.waktu,
    required this.keterangan,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(label,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: isSelected ? Colors.white : AppColors.onSurfaceVariant)),
                Icon(Icons.wb_twilight,
                    size: 16,
                    color: isSelected ? Colors.white : AppColors.onSurfaceVariant),
              ],
            ),
            const SizedBox(height: 4),
            Text(waktu,
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : AppColors.onSurface)),
            const SizedBox(height: 2),
            Text(keterangan,
                style: TextStyle(
                    fontSize: 9,
                    color: isSelected
                        ? Colors.white.withOpacity(0.8)
                        : AppColors.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }
}

class _RincianRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _RincianRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: TextStyle(
                  fontSize: 13,
                  color: isBold ? AppColors.onSurface : AppColors.onSurfaceVariant)),
          Text(value,
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
                  color: isBold ? AppColors.onSurface : AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _SkemaRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isNow;

  const _SkemaRow({
    required this.label,
    required this.value,
    required this.isNow,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary)),
                Text(isNow ? 'Dibayar saat ini' : 'Sebelum serah terima',
                    style: const TextStyle(
                        fontSize: 10, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          Text(value,
              style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary)),
        ],
      ),
    );
  }
}
