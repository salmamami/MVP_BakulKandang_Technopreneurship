import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DetailTernakScreen extends StatelessWidget {
  const DetailTernakScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)?.settings.arguments;
    final data = arguments is Map
        ? Map<String, dynamic>.from(arguments)
        : <String, dynamic>{};
    final nama = _value(data['nama'], 'Ternak');
    final jenis = _value(data['jenis'], 'Jenis belum dicantumkan');
    final harga = _price(data['harga']);
    final image = _value(data['image'], '');
    final peternak = _value(data['peternak'], 'Peternak belum dicantumkan');
    final isVerified = data['verified'] == true;
    final hasListing = data.isNotEmpty;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Detail ternak'),
        backgroundColor: AppColors.surface,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: SizedBox(
                    height: 240,
                    width: double.infinity,
                    child: image.isEmpty
                        ? _imagePlaceholder()
                        : image.startsWith('http')
                            ? Image.network(
                                image,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    _imagePlaceholder(),
                              )
                            : Image.asset(
                                image,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    _imagePlaceholder(),
                              ),
                  ),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(
                      avatar: const Icon(Icons.pets, size: 16),
                      label: Text(jenis),
                    ),
                    if (isVerified)
                      const Chip(
                        avatar: Icon(Icons.verified, size: 16),
                        label: Text('Peternak terverifikasi'),
                      ),
                  ],
                ),
                Text(nama, style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Harga ternak',
                          style: Theme.of(context).textTheme.bodyMedium),
                      const SizedBox(height: 4),
                      Text(
                        _formatPrice(harga),
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Konfirmasi biaya pengiriman langsung dengan peternak.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text('Informasi ternak',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                _InfoRow(
                  icon: Icons.scale,
                  label: 'Bobot',
                  value: _value(data['bobot'], 'Belum dicantumkan'),
                ),
                _InfoRow(
                  icon: Icons.event,
                  label: 'Usia',
                  value: _value(data['usia'], 'Belum dicantumkan'),
                ),
                _InfoRow(
                  icon: Icons.location_on_outlined,
                  label: 'Jarak tercatat',
                  value: _value(data['jarak'], 'Belum dicantumkan'),
                ),
                const SizedBox(height: 24),
                Text('Peternak', style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: AppColors.primaryContainer,
                        child: Icon(Icons.person, color: AppColors.primary),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(peternak,
                            style: Theme.of(context).textTheme.titleMedium),
                      ),
                      if (isVerified)
                        const Icon(Icons.verified, color: AppColors.primary),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text('Dokumen dan kesehatan',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerLowest,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline, color: AppColors.secondary),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Dokumen dan catatan kesehatan belum dicantumkan pada listing ini. Pastikan informasi tersebut dengan peternak sebelum bertransaksi.',
                        ),
                      ),
                    ],
                  ),
                ),
                if (!hasListing) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Data listing tidak tersedia. Kembali ke beranda dan pilih ternak yang masih tampil.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                border: Border(
                  top: BorderSide(color: AppColors.outlineVariant),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Harga',
                            style: Theme.of(context).textTheme.bodySmall),
                        Text(
                          _formatPrice(harga),
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  FilledButton.icon(
                    onPressed: hasListing
                        ? () => Navigator.pushNamed(
                              context,
                              AppRoutes.checkout,
                              arguments: data,
                            )
                        : null,
                    icon: const Icon(Icons.shopping_bag_outlined),
                    label: const Text('Lanjut'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _imagePlaceholder() {
    return const ColoredBox(
      color: AppColors.surfaceContainerLow,
      child: Center(
        child: Icon(
          Icons.image_not_supported_outlined,
          color: AppColors.outlineVariant,
          size: 48,
        ),
      ),
    );
  }

  String _value(dynamic value, String fallback) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? fallback : text;
  }

  int _price(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  String _formatPrice(int price) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(price);
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.secondary),
          const SizedBox(width: 12),
          Expanded(child: Text(label)),
          Text(value, style: Theme.of(context).textTheme.titleSmall),
        ],
      ),
    );
  }
}
