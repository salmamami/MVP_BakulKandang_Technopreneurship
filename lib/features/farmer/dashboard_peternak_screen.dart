import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:bakul_kandang_app/core/auth/user_session.dart';
import 'package:bakul_kandang_app/core/services/firestore_service.dart';
import 'package:flutter/material.dart';
import 'listing_form_screen.dart';
import 'farmer_orders_screen.dart';

class DashboardPeternakScreen extends StatefulWidget {
  const DashboardPeternakScreen({super.key});

  @override
  State<DashboardPeternakScreen> createState() => _DashboardPeternakScreenState();
}

class _DashboardPeternakScreenState extends State<DashboardPeternakScreen> {
  int _currentIndex = 0;
  final FirestoreService _firestore = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: const Border(bottom: BorderSide(color: AppColors.outlineVariant)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.primaryContainer, width: 2),
                    ),
                    child: const Icon(Icons.person, color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('Kandang Menoreh', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            const Icon(Icons.verified, size: 16, color: AppColors.primary),
                          ],
                        ),
                        Text('H. Dedi Sutrisno', style: Theme.of(context).textTheme.bodyMedium),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                    child: const Text('Buka', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.primary)),
                  ),
                  IconButton(
                    icon: const Icon(Icons.notifications, color: AppColors.onSurface, size: 22),
                    onPressed: () => _info(context, 'Belum ada notifikasi baru'),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero scan
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 52,
                                height: 52,
                                decoration: BoxDecoration(color: AppColors.primaryContainer.withOpacity(0.5), borderRadius: BorderRadius.circular(12)),
                                child: const Icon(Icons.qr_code_scanner, color: AppColors.onPrimary, size: 32),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                      decoration: BoxDecoration(color: AppColors.primaryContainer.withOpacity(0.3), borderRadius: BorderRadius.circular(10)),
                                      child: const Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(Icons.circle, size: 6, color: AppColors.onPrimary),
                                          SizedBox(width: 6),
                                          Text('Wajib di Kandang', style: TextStyle(fontSize: 10, color: AppColors.onPrimary)),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text('Scan Voucher Serah Terima', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: AppColors.onPrimary, fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 4),
                                    Text('Arahkan kamera ke kode QR di HP pembeli saat serah terima ternak. Saldo otomatis cair detik itu juga!', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.onPrimaryContainer)),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: () => Navigator.pushNamed(context, AppRoutes.scanVoucher),
                              style: ElevatedButton.styleFrom(backgroundColor: AppColors.surfaceContainerLowest, foregroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                              child: const Text('Buka Kamera & Scan Sekarang'),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Saldo
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                                child: const Icon(Icons.payments, size: 18, color: AppColors.secondary),
                              ),
                              const SizedBox(width: 8),
                              Expanded(child: Text('Saldo Hasil Penjualan', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
                              TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FarmerOrdersScreen())), child: const Text('Riwayat')),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text('Rp 18.450.000', style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
                          Text('Rekening BRI', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.onSurfaceVariant)),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(12)),
                            child: Row(
                              children: [
                                const Icon(Icons.lock, size: 16, color: AppColors.secondary),
                                const SizedBox(width: 8),
                                Expanded(child: Text('Tertahan di Escrow (3 Transaksi)', style: Theme.of(context).textTheme.bodySmall)),
                                const SizedBox(width: 8),
                                Text('Rp 7.407.000', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton(
                              onPressed: () => _info(context, 'Permintaan tarik saldo Rp 18.450.000 ke rekening BRI dikirim'),
                              child: const Text('Tarik Saldo ke Rekening'),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(12)),
                            child: Row(
                              children: [
                                const Icon(Icons.verified_user, size: 16, color: AppColors.primary),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text('Dana pembeli aman terverifikasi di rekening bersama. Uang langsung masuk saldo begitu tanda terima discan.', style: Theme.of(context).textTheme.bodySmall),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Jadwal
                    _Section(title: 'Jadwal Serah Terima Hari Ini', badge: '2 Ternak', badgeValue: 'Kamis, 24 Okt'),
                    const SizedBox(height: 12),
                    _JadwalCard(
                      slot: 'Slot Pagi (08.30 WIB)',
                      lot: 'Lot #BK-2024-089',
                      nama: 'Kambing PE Ras Kaligesing',
                      detail: 'Jantan • Gigi Poel 2 • Tanduk Rapi',
                      status: 'Menunggu Kedatangan Pembeli',
                      statusColor: AppColors.tertiary,
                      metode: 'Jemput Mandiri di Kandang',
                      pembeli: 'Pak Joko Santoso',
                      buttonText: 'Verifikasi Kode Serah Terima',
                      buttonColor: AppColors.primaryContainer,
                    ),
                    const SizedBox(height: 12),
                    _JadwalCard(
                      slot: 'Slot Sore (16.00 WIB)',
                      lot: 'Lot #BK-2024-072',
                      nama: 'Sapi Limousin Jantan Super',
                      detail: 'Jantan • Bobot Riil 540kg • Sehat SKKH',
                      status: 'Diantar Armada Kandang',
                      statusColor: AppColors.primary,
                      metode: 'Tujuan Antar:',
                      pembeli: 'Bpk. Rahmat Hidayat (Sleman)',
                      buttonText: 'Lihat Detail Muatan & Surat Jalan',
                      buttonColor: AppColors.surfaceContainer,
                      isSecondary: true,
                    ),

                    const SizedBox(height: 16),

                    // Pesanan masuk
                    _Section(title: 'Pesanan Masuk', badge: '1 Baru', badgeValue: 'Maks konfirmasi 4 jam', badgeColor: AppColors.error),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Kambing Boer Jantan Unggul', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                              Text('Calon Pembeli: Ibu Siti Maryam', style: Theme.of(context).textTheme.bodySmall),
                              const SizedBox(height: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                                    child: const Text('DP 80% Terkunci', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary)),
                                  ),
                                  const SizedBox(height: 4),
                                  Text('Rp 2.800.000', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.15), borderRadius: BorderRadius.circular(12)),
                            child: Row(
                              children: [
                                const Icon(Icons.info, size: 18, color: AppColors.secondary),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text('Pastikan kambing masih ada di kandang dan kondisi sehat sebelum menerima pesanan ini.', style: Theme.of(context).textTheme.bodySmall),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(onPressed: () => _info(context, 'Pesanan Kambing Boer ditolak'), child: const Text('Tolak')),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: () => _info(context, 'Pesanan Kambing Boer diterima'),
                                  child: const Text('Terima Pesanan'),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Bantuan
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(16)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
                                child: const Icon(Icons.support_agent, color: Colors.white, size: 20),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Pendamping Lapangan Kandang', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                                    Text('Kendala transaksi, surat jalan SKKH, atau butuh dokter hewan?', style: Theme.of(context).textTheme.bodySmall),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: OutlinedButton.icon(
                              onPressed: () => Navigator.pushNamed(context, AppRoutes.chat),
                              icon: const Icon(Icons.forum, size: 18, color: AppColors.primary),
                              label: const Text('Tanya Mas Anton'),
                              style: OutlinedButton.styleFrom(foregroundColor: AppColors.onSurface, side: const BorderSide(color: AppColors.outlineVariant)),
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

            // Bottom nav
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(color: AppColors.surface.withOpacity(0.95), border: const Border(top: BorderSide(color: AppColors.outlineVariant))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavItem(
                    icon: Icons.dashboard,
                    label: 'Dashboard',
                    isSelected: _currentIndex == 0,
                    onTap: () => setState(() => _currentIndex = 0),
                  ),
                  _NavItem(
                    icon: Icons.pets,
                    label: 'Listing',
                    isSelected: _currentIndex == 1,
                    onTap: () {
                      setState(() => _currentIndex = 1);
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const ListingManagerScreen()));
                    },
                  ),
                  _NavItem(
                    icon: Icons.qr_code_scanner,
                    label: 'Scan',
                    isSelected: _currentIndex == 2,
                    isFab: true,
                    onTap: () {
                      setState(() => _currentIndex = 2);
                      Navigator.pushNamed(context, AppRoutes.scanVoucher);
                    },
                  ),
                  _NavItem(
                    icon: Icons.receipt_long,
                    label: 'Pesanan',
                    isSelected: _currentIndex == 3,
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FarmerOrdersScreen())),
                  ),
                  _NavItem(
                    icon: Icons.account_balance_wallet,
                    label: 'Akun',
                    isSelected: _currentIndex == 4,
                    onTap: () => Navigator.pushNamed(context, AppRoutes.akun),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void _info(BuildContext context, String pesan) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
}

class _Section extends StatelessWidget {
  final String title;
  final String? badge;
  final String? badgeValue;
  final Color? badgeColor;
  const _Section({required this.title, this.badge, this.badgeValue, this.badgeColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            badgeValue == null ? title : '$title ($badgeValue)',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        if (badge != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
            decoration: BoxDecoration(color: (badgeColor ?? AppColors.secondary).withOpacity(0.15), borderRadius: BorderRadius.circular(10)),
            child: Text(badge!, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: badgeColor ?? AppColors.secondary)),
          ),
      ],
    );
  }
}

class _JadwalCard extends StatelessWidget {
  final String slot;
  final String lot;
  final String nama;
  final String detail;
  final String status;
  final Color statusColor;
  final String metode;
  final String pembeli;
  final String buttonText;
  final Color buttonColor;
  final bool isSecondary;
  const _JadwalCard({required this.slot, required this.lot, required this.nama, required this.detail, required this.status, required this.statusColor, required this.metode, required this.pembeli, required this.buttonText, required this.buttonColor, this.isSecondary = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(16)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.wb_twilight, size: 18, color: AppColors.secondary),
              const SizedBox(width: 6),
              Expanded(child: Text(slot, style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.secondary, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(6)),
                child: Text(lot, style: const TextStyle(fontSize: 10, fontFamily: 'monospace', color: AppColors.onSurfaceVariant)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.pets, color: AppColors.secondary, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(nama, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    Text(detail, style: Theme.of(context).textTheme.bodySmall),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Container(width: 4, height: 4, decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle)),
                        const SizedBox(width: 6),
                        Text(status, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: statusColor)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(12)),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(metode, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.onSurfaceVariant)),
                      const SizedBox(height: 2),
                      Text(pembeli, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                if (!isSecondary) const Text('Siapkan SKKH', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.secondary)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: isSecondary
                ? OutlinedButton(
                    onPressed: () => _info(context, '$nama: $metode $pembeli'),
                    style: OutlinedButton.styleFrom(foregroundColor: AppColors.onSurface, side: const BorderSide(color: AppColors.outlineVariant)),
                    child: Text(buttonText, textAlign: TextAlign.center),
                  )
                : ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.scanVoucher),
                    style: ElevatedButton.styleFrom(backgroundColor: buttonColor, foregroundColor: buttonColor == AppColors.primaryContainer ? AppColors.onPrimaryContainer : AppColors.onSurface, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    child: Text(buttonText, textAlign: TextAlign.center),
                  ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final bool isFab;
  final VoidCallback onTap;
  const _NavItem({required this.icon, required this.label, required this.isSelected, this.isFab = false, required this.onTap});

  @override
  Widget build(BuildContext context) {
    if (isFab) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
          child: const Icon(Icons.qr_code_scanner, color: Colors.white, size: 30),
        ),
      );
    }
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 24, color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 10, color: isSelected ? AppColors.primary : AppColors.onSurfaceVariant, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
        ],
      ),
    );
  }
}
