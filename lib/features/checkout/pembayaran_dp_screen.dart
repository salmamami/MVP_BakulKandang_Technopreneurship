import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class PembayaranDpScreen extends StatelessWidget {
  const PembayaranDpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const dp = 3292000;
    const total = 4115000;
    const sisa = 823000;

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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Order metadata
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(16)),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.receipt_long, color: AppColors.primary, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('No. Pesanan', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.onSurfaceVariant)),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(6)),
                              child: const Text('#BK-2024-089', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, fontFamily: 'monospace', color: AppColors.onSurface)),
                            ),
                          ],
                        ),
                        Text('DP 80% Kambing PE Kaligesing', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.15), borderRadius: BorderRadius.circular(20)),
                    child: const Text('Menunggu Pembayaran', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.secondary)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Countdown
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(16)),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.timer, size: 18, color: AppColors.tertiary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Selesaikan Pembayaran Dalam', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.tertiary, fontWeight: FontWeight.bold)),
                            Text('Aktif', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.onSurfaceVariant)),
                          ],
                        ),
                      ),
                      const Text('23:59:42', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary, fontFamily: 'monospace')),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Batas Akhir Waktu', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.onSurfaceVariant)),
                            Text('Jumat, 25 Okt 2024', style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.info, size: 16, color: AppColors.tertiary),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text('Jatuh tempo tepat pukul 14.30 WIB. Tagihan akan otomatis kedaluwarsa.', style: Theme.of(context).textTheme.bodySmall),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Amount
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Total Pembayaran Uang Muka (DP 80%)', style: Theme.of(context).textTheme.labelMedium),
                      IconButton(icon: const Icon(Icons.content_copy, color: AppColors.primary, size: 20), onPressed: () {}),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text('Rp', style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.primary)),
                      const SizedBox(width: 4),
                      Text('3.292.000', style: Theme.of(context).textTheme.displayLarge?.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold, fontFamily: 'monospace')),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle, size: 18, color: AppColors.primary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text('Transfer tepat hingga 3 digit terakhir untuk verifikasi instan sistem otomatis.', style: Theme.of(context).textTheme.bodySmall),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _Row(label: 'Total Keseluruhan (Ternak + Ongkir)', value: 'Rp $total'),
                  _Row(label: 'Sisa Pelunasan (20%) H-1 Pengiriman', value: 'Rp $sisa'),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Bank selection
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Pilih Bank Virtual Account', style: Theme.of(context).textTheme.titleMedium),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.verified, size: 12, color: AppColors.primary),
                        SizedBox(width: 4),
                        Text('Bebas Biaya Admin', style: TextStyle(fontSize: 10, color: AppColors.primary)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 110,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: const [
                  _BankCard(kode: 'MANDIRI', nama: 'Bank Mandiri', keterangan: 'Auto Verifikasi', isSelected: true),
                  _BankCard(kode: 'BCA', nama: 'BCA', keterangan: 'Virtual Account', isSelected: false),
                  _BankCard(kode: 'BRI', nama: 'BRI', keterangan: 'BRIVA 24 Jam', isSelected: false),
                  _BankCard(kode: 'BNI', nama: 'BNI', keterangan: 'Virtual Account', isSelected: false),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // VA detail
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(16)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.account_balance, size: 20, color: AppColors.primary),
                          const SizedBox(width: 6),
                          Text('Mandiri Virtual Account', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                        child: const Text('Otomatis Terverifikasi', style: TextStyle(fontSize: 9, color: AppColors.primary)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('Nomor Virtual Account', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.onSurfaceVariant)),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('8870812345678901', style: TextStyle(fontFamily: 'monospace', fontWeight: FontWeight.bold, color: AppColors.onSurface)),
                      SizedBox(
                        width: 44,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: EdgeInsets.zero),
                          child: const Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.content_copy, size: 16, color: Colors.white), SizedBox(width: 4), Text('Salin', style: TextStyle(fontSize: 10, color: Colors.white))]),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _Row(label: 'Nama Penerima / Rekening', value: 'Bakul Kandang - Escrow Ternak'),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Escrow
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(16)),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
                    child: const Icon(Icons.gavel, size: 20, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Rekening Bersama Resmi Bakul Kandang', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold, color: AppColors.primary)),
                        const SizedBox(height: 4),
                        Text('Dana DP 80% disimpan aman dalam escrow. Pembayaran baru diteruskan ke peternak Menoreh Farm setelah fisik ternak lolos uji surat karantina & verifikasi kesehatan.', style: Theme.of(context).textTheme.bodySmall),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Petunjuk
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text('Petunjuk Pembayaran', style: Theme.of(context).textTheme.titleMedium),
            ),
            const SizedBox(height: 8),
            _Accordion(title: "Livin' by Mandiri (Mobile Banking)", icon: Icons.phone_android, isExpanded: true, items: const [
              'Buka aplikasi Livin\' by Mandiri lalu masuk dengan password atau biometrik Anda.',
              'Pilih menu Bayar > pilih Pembayaran Baru > ketuk Virtual Account.',
              'Masukkan nomor Virtual Account 8870812345678901 lalu tekan Lanjut.',
              'Pastikan nama merchant tertera Bakul Kandang - Escrow dan nominal tagihan DP tepat Rp 3.292.000.',
              'Masukkan PIN Livin\' Anda. Simpan bukti transfer digital transaksi Anda.',
            ]),
            _Accordion(title: 'ATM Mandiri', icon: Icons.local_atm, items: const [
              'Masukkan kartu ATM Mandiri dan PIN Anda.',
              'Pilih menu Bayar / Beli > pilih menu Multi Payment.',
              'Masukkan kode perusahaan 88708 lalu tekan Benar.',
              'Masukkan nomor Virtual Account tujuan lalu konfirmasi nominal tagihan.',
            ]),
            _Accordion(title: 'Internet Banking Mandiri', icon: Icons.language, items: const [
              'Masuk ke Mandiri Internet Banking pada peramban web Anda.',
              'Buka menu Pembayaran > sub menu Multi Payment.',
              'Pilih rekening sumber dan masukkan nomor Virtual Account tagihan ternak.',
            ]),

            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: AppColors.surface.withOpacity(0.95), border: const Border(top: BorderSide(color: AppColors.outlineVariant))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(onPressed: () {}, child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.sync, size: 18), SizedBox(width: 6), Text('Cek Status')])),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(onPressed: () => Navigator.pushNamed(context, AppRoutes.voucher), child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.check_circle, size: 18), SizedBox(width: 6), Text('Saya Sudah Bayar')])),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.bolt, size: 14, color: AppColors.primary),
                const SizedBox(width: 4),
                Text('Verifikasi otomatis 24 jam tanpa perlu unggah struk manual', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.onSurfaceVariant)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  const _Row({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.onSurfaceVariant)),
          Text(value, style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

class _BankCard extends StatelessWidget {
  final String kode;
  final String nama;
  final String keterangan;
  final bool isSelected;
  const _BankCard({required this.kode, required this.nama, required this.keterangan, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isSelected ? AppColors.primary : AppColors.outlineVariant, width: isSelected ? 2 : 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(6)),
                child: Center(child: Text(kode, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.onSurface))),
              ),
              if (isSelected)
                Container(
                  width: 16,
                  height: 16,
                  decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                  child: const Icon(Icons.check, size: 10, color: Colors.white),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(nama, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          Text(keterangan, style: const TextStyle(fontSize: 10, color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _Accordion extends StatefulWidget {
  final String title;
  final IconData icon;
  final bool isExpanded;
  final List<String> items;
  const _Accordion({required this.title, required this.icon, this.isExpanded = false, required this.items});

  @override
  State<_Accordion> createState() => _AccordionState();
}

class _AccordionState extends State<_Accordion> {
  late bool _expanded;

  @override
  void initState() {
    super.initState();
    _expanded = widget.isExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                Icon(widget.icon, size: 20, color: AppColors.primary),
                const SizedBox(width: 12),
                Expanded(child: Text(widget.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold))),
                Icon(_expanded ? Icons.expand_less : Icons.expand_more, size: 20, color: AppColors.onSurfaceVariant),
              ],
            ),
          ),
        ),
        if (_expanded)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16).copyWith(bottom: 16),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(16), bottomRight: Radius.circular(16)),
              border: Border(left: BorderSide(color: AppColors.outlineVariant), right: BorderSide(color: AppColors.outlineVariant), bottom: BorderSide(color: AppColors.outlineVariant)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: widget.items.asMap().entries.map((e) {
                final i = e.key;
                final item = e.value;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(4)),
                        child: Center(child: Text('${i + 1}', style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppColors.primary))),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: Text(item, style: Theme.of(context).textTheme.bodySmall)),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}
