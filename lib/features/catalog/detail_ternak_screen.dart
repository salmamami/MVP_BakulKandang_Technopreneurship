import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:bakul_kandang_app/features/checkout/checkout_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DetailTernakScreen extends StatelessWidget {
  const DetailTernakScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments;
    final data = args is Map ? args : <String, dynamic>{};
    final rupiah = NumberFormat.decimalPattern('id');

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: ListView(
        children: [
          // Hero image
          Stack(
            children: [
              Container(
                width: double.infinity,
                height: 280,
                color: AppColors.surfaceContainerLow,
                child: data['image'] != null && data['image'].toString().isNotEmpty
                    ? data['image'].toString().startsWith('http')
                        ? Image.network(data['image'], fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, color: AppColors.outlineVariant, size: 60))
                        : Image.asset(data['image'], fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, color: AppColors.outlineVariant, size: 60))
                    : const Icon(Icons.image_not_supported, color: AppColors.outlineVariant, size: 60),
              ),
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.verified, size: 12, color: Colors.white),
                      SizedBox(width: 4),
                      Text('Grade A Super', style: TextStyle(fontSize: 10, color: Colors.white)),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.tertiary.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text('Siap Qurban', style: TextStyle(fontSize: 10, color: Colors.white)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Lot & title
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              children: [
                Text('Lot #BK-2024-089', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.secondary)),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.schedule, size: 14, color: AppColors.primary),
                    const SizedBox(width: 4),
                    Text('Diperbarui 2 jam lalu', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.primary)),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(data['nama']?.toString() ?? 'Ternak', style: Theme.of(context).textTheme.headlineLarge),
          ),

          // Price card
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(24)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      const Text('Harga Transaksi Langsung'),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
                        child: const Text('Nett di Kandang', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.secondary)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Rp ${rupiah.format(int.tryParse(data['harga']?.toString() ?? '') ?? 0)}',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),

          // Guarantees
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: _GuaranteeChip(icon: Icons.verified_user, label: 'Garansi Hidup', subtitle: 'Sampai tujuan aman', color: AppColors.primary),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _GuaranteeChip(icon: Icons.grass, label: 'Penitipan Gratis', subtitle: 'Hingga H-3 Idul Adha', color: AppColors.secondary),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Spesifikasi
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.tune, size: 20, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Text('Spesifikasi Ternak', style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
                Text('Sertifikasi Fisik', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                _SpecRow(icon: Icons.pets, label: 'Ras / Trah', value: data['jenis']?.toString() ?? '-', subtitle: 'Ternak terverifikasi'),
                const SizedBox(height: 8),
                _SpecRow(icon: Icons.event_available, label: 'Usia & Poel', value: data['usia']?.toString() ?? '-', subtitle: 'Sah syarat Qurban'),
                const SizedBox(height: 8),
                _SpecRow(icon: Icons.scale, label: 'Bobot Hidup', value: data['bobot']?.toString() ?? '-', subtitle: 'Timbang digital'),
                const SizedBox(height: 8),
                _SpecRow(icon: Icons.storefront, label: 'Peternak', value: data['peternak']?.toString() ?? '-', subtitle: '📍 ${data['jarak'] ?? '-'} dari lokasimu'),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Rekam medis
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.medical_services, size: 20, color: AppColors.primary),
                    const SizedBox(width: 8),
                    Expanded(child: Text('Rekam Medis & Kesehatan', style: Theme.of(context).textTheme.titleMedium)),
                  ],
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                  child: const Text('Resmi Teruji', style: TextStyle(fontSize: 10, color: AppColors.primary)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(20)),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                        child: const Icon(Icons.health_and_safety, color: Colors.white, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Prima & Bebas PMK', style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
                            Text('Pemeriksaan Drh. Dinas Peternakan Kulon Progo', style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _HealthItem(icon: Icons.check_circle, label: 'Vaksinasi Lengkap', detail: 'Vaksin PMK Dosis 2 lengkap, obat cacing terakhir 15 hari lalu.'),
                  const SizedBox(height: 12),
                  _HealthItem(icon: Icons.check_circle, label: 'Nafsu Makan & Pencernaan', detail: 'Makan hijauan (Gamal, Kaliandra, Odot). Rumen aktif sehat.'),
                  const SizedBox(height: 12),
                  _HealthItem(icon: Icons.check_circle, label: 'Pemeriksaan Fisik', detail: 'Telinga lemas, moncong cembung, kaki kokoh tanpa cacat.'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // SKKH
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('SKKH: vaksin PMK dosis 2 lengkap, diperiksa Dinas Peternakan Kulon Progo'))),
                child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.description, size: 18), SizedBox(width: 8), Text('Lihat Surat SKKH')]),
              ),
            ),
          ),

          // Profil peternak
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.storefront, size: 20, color: AppColors.primary),
                const SizedBox(width: 8),
                Text('Profil Peternak & Kandang', style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(20)),
              child: Row(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(color: AppColors.primaryContainer, borderRadius: BorderRadius.circular(16)),
                    child: const Icon(Icons.person, color: AppColors.primary, size: 28),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('H. Dedi Sutrisno', style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(width: 8),
                            const Icon(Icons.verified, size: 16, color: AppColors.primary),
                          ],
                        ),
                        Text('Menoreh Farm Kalibawang, Kulon Progo', style: Theme.of(context).textTheme.bodySmall),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.15), borderRadius: BorderRadius.circular(6)),
                              child: const Text('Super Breeder', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.secondary)),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star, size: 14, color: AppColors.tertiary),
                                const SizedBox(width: 4),
                                Text('4.9 (128 Ulasan)', style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Trust stats
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(16)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _TrustStat(value: '99%', label: 'Sesuai Fisik'),
                  _TrustStat(value: '< 15 Mnt', label: 'Balas Chat'),
                  _TrustStat(value: '7.8 km', label: 'Dari Lokasi'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Map
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              height: 100,
              decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(16)),
              child: Stack(
                children: [
                  const Center(child: Icon(Icons.map, size: 40, color: AppColors.outlineVariant)),
                  Positioned(
                    bottom: 8,
                    left: 8,
                    right: 8,
                    child: Row(
                      children: [
                        const Icon(Icons.pin_drop, size: 16, color: AppColors.primary),
                        const SizedBox(width: 4),
                        const Expanded(child: Text('Kandang Kaligesing Utama', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
                        TextButton(
                          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Kandang Menoreh Farm, Kalibawang, Kulon Progo'))),
                          child: const Text('Buka Peta'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),

          // Beli Sekarang
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(
                  context,
                  AppRoutes.checkout,
                  arguments: data,
                ),
                child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.shopping_bag, size: 20), SizedBox(width: 8), Text('Beli Sekarang')]),
              ),
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _GuaranteeChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  const _GuaranteeChip({required this.icon, required this.label, required this.subtitle, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.outlineVariant)),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: color.withOpacity(0.15), borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(fontSize: 9), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String subtitle;
  const _SpecRow({required this.icon, required this.label, required this.value, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 17, color: AppColors.secondary),
              const SizedBox(width: 6),
              Text(label, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
            ],
          ),
          const SizedBox(height: 4),
          Text(value, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold)),
          Text(subtitle, style: const TextStyle(fontSize: 9, color: AppColors.onSurfaceVariant)),
        ],
      ),
    );
  }
}

class _HealthItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String detail;
  const _HealthItem({required this.icon, required this.label, required this.detail});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Text(detail, style: const TextStyle(fontSize: 11, color: AppColors.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TrustStat extends StatelessWidget {
  final String value;
  final String label;
  const _TrustStat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold, color: AppColors.primary)),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 9, color: AppColors.onSurfaceVariant)),
      ],
    );
  }
}
