import 'package:bakul_kandang_app/core/auth/user_session.dart';
import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/services/firestore_service.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BerandaScreen extends StatefulWidget {
  const BerandaScreen({super.key});

  @override
  State<BerandaScreen> createState() => _BerandaScreenState();
}

class _BerandaScreenState extends State<BerandaScreen> {
  String _selectedKategori = 'Sapi';
  String _query = '';
  final FirestoreService _firestore = FirestoreService();

  final List<String> _kategori = ['Sapi', 'Kambing', 'Domba', 'Unggas'];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Halo, Pak Joko', style: Theme.of(context).textTheme.headlineLarge),
                            Text('Cari hewan ternak sehat dari kandang terpercaya.', style: Theme.of(context).textTheme.bodyMedium),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(20)),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.circle, size: 8, color: AppColors.primary),
                            SizedBox(width: 6),
                            Text('Pasar Buka', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.onSurfaceVariant)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(color: AppColors.surfaceContainerLow, borderRadius: BorderRadius.circular(16)),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on, size: 18, color: AppColors.secondary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text('Sleman, D.I. Yogyakarta, radius 25 km', style: Theme.of(context).textTheme.bodyMedium, overflow: TextOverflow.ellipsis),
                        ),
                        TextButton(
                          onPressed: () => _info(context, 'Lokasi tetap Sleman, D.I. Yogyakarta'),
                          child: const Text('Ubah'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          onChanged: (value) => setState(() => _query = value.trim().toLowerCase()),
                          decoration: InputDecoration(
                            hintText: 'Cari sapi Limousin, kambing PE, domba...',
                            prefixIcon: const Icon(Icons.search),
                            filled: true,
                            fillColor: AppColors.surfaceContainerLowest,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => _info(context, 'Filter aktif: kategori $_selectedKategori, radius 25 km'),
                        child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(24)),
                          child: const Icon(Icons.tune, color: Colors.white, size: 24),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Category chips
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Pilih Jenis Ternak', style: Theme.of(context).textTheme.titleMedium),
                      Text('${_getListingsCount()} Tersedia', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.secondary)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 56,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _kategori.length,
                      itemBuilder: (context, index) {
                        final kategori = _kategori[index];
                        final isSelected = _selectedKategori == kategori;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedKategori = kategori),
                            child: Center(
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                decoration: BoxDecoration(
                                  color: isSelected ? AppColors.primary : AppColors.surfaceContainerLow,
                                  borderRadius: BorderRadius.circular(9999),
                                ),
                                child: Text(
                                  '${_emoji(kategori)} $kategori',
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : AppColors.onSurfaceVariant,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Trust banner
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.surfaceContainer, borderRadius: BorderRadius.circular(20)),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.verified_user, color: AppColors.primary, size: 28),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text('Jaminan 100% Bebas PMK', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.primary)),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(color: AppColors.secondary.withOpacity(0.15), borderRadius: BorderRadius.circular(6)),
                                child: const Text('Resmi', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.secondary)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text('Vaksinasi lengkap & armada kirim khusus ternak higienis.', style: Theme.of(context).textTheme.bodySmall),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Listing section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Ternak Siap Kirim', style: Theme.of(context).textTheme.headlineMedium),
                  TextButton(
                    onPressed: () => _info(context, 'Urutan tetap: ternak terdekat'),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [Text('Terdekat'), Icon(Icons.expand_more, size: 16)],
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                      stream: _firestore.getListings(),
                      builder: (context, snapshot) {
                        if (snapshot.hasError) {
                          return _demoListings();
                        }
                        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          return _demoListings();
                        }
                        final docs = snapshot.data!.docs.where((doc) {
                          final data = doc.data() as Map<String, dynamic>;
                          if (_selectedKategori != 'Sapi' && data['jenis'] != _selectedKategori) return false;
                          if (_query.isNotEmpty && !(data['nama'] ?? '').toString().toLowerCase().contains(_query)) return false;
                          return true;
                        }).toList();
                        if (docs.isEmpty) {
                          return const Center(child: Text('Tidak ada ternak dalam kategori ini'));
                        }
                        return ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: docs.length,
                          itemBuilder: (context, index) {
                            final doc = docs[index];
                            final data = doc.data() as Map<String, dynamic>;
                            return _TernakCard(
                              id: doc.id,
                              nama: data['nama'] ?? '',
                              jenis: data['jenis'] ?? '',
                              harga: data['harga'] ?? 0,
                              bobot: data['bobot'] ?? '',
                              usia: data['usia'] ?? '',
                              peternak: data['peternak'] ?? '',
                              jarak: data['jarak'] ?? '',
                              image: data['image'] ?? '',
                              verified: data['verified'] ?? false,
                            );
                          },
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        onTap: (index) {
          switch (index) {
            case 1:
              Navigator.pushNamed(context, AppRoutes.pesanan);
              break;
            case 2:
              if (UserSession.isPenjual) {
                Navigator.pushNamed(context, AppRoutes.voucher);
              } else {
                Navigator.pushNamed(context, AppRoutes.chat);
              }
              break;
            case 3:
              if (UserSession.isPenjual) {
                Navigator.pushNamed(context, AppRoutes.chat);
              } else {
                Navigator.pushNamed(context, AppRoutes.akun);
              }
              break;
            case 4:
              if (UserSession.isPenjual) {
                Navigator.pushNamed(context, AppRoutes.akun);
              }
              break;
          }
        },
        items: UserSession.isPenjual
            ? const [
                BottomNavigationBarItem(icon: Icon(Icons.cottage), label: 'Beranda'),
                BottomNavigationBarItem(icon: Icon(Icons.inventory_2), label: 'Pesanan'),
                BottomNavigationBarItem(icon: Icon(Icons.confirmation_number), label: 'Voucher'),
                BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
              ]
            : const [
                BottomNavigationBarItem(icon: Icon(Icons.cottage), label: 'Beranda'),
                BottomNavigationBarItem(icon: Icon(Icons.inventory_2), label: 'Pesanan'),
                BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
                BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
              ],
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.onSurfaceVariant,
      ),
    );
  }

  Widget _demoListings() {
    final demo = [
      (id: 'sapi-limousin', nama: 'Sapi Limousin Jantan Super', jenis: 'Sapi', harga: 26500000, bobot: '540 kg', usia: '2,5 Thn', peternak: 'Barokah Farm', jarak: '12 km', image: 'assets/images/sapi_limousin.png'),
      (id: 'kambing-pe', nama: 'Kambing PE Ras Kaligesing', jenis: 'Kambing', harga: 3850000, bobot: '68 kg', usia: '1,5 Tahun', peternak: 'Pak Hadi', jarak: '8 km', image: 'assets/images/kambing_pe.png'),
      (id: 'domba-garut', nama: 'Domba Garut Peternak Tanduk', jenis: 'Domba', harga: 5200000, bobot: '62 kg', usia: '2 Tahun', peternak: 'Kang Asep', jarak: '15 km', image: 'assets/images/domba_garut.png'),
      (id: 'ayam-kampung', nama: 'Ayam Kampung Super (KUB)', jenis: 'Unggas', harga: 650000, bobot: '1,2 kg', usia: '3,5 Bulan', peternak: 'Bu Rini', jarak: '5 km', image: 'assets/images/ayam_kampung.png'),
    ].where((d) {
      if (_selectedKategori != 'Sapi' && d.jenis != _selectedKategori) return false;
      if (_query.isNotEmpty && !d.nama.toLowerCase().contains(_query)) return false;
      return true;
    }).toList();

    if (demo.isEmpty) {
      return const Center(child: Text('Tidak ada ternak dalam kategori ini'));
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: demo.length,
      itemBuilder: (context, index) {
        final d = demo[index];
        return _TernakCard(
          id: d.id,
          nama: d.nama,
          jenis: d.jenis,
          harga: d.harga,
          bobot: d.bobot,
          usia: d.usia,
          peternak: d.peternak,
          jarak: d.jarak,
          image: d.image,
          verified: true,
        );
      },
    );
  }

  void _info(BuildContext context, String pesan) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
  }

  int _getListingsCount() {
    return 4;
  }

  String _emoji(String kategori) {
    switch (kategori) {
      case 'Sapi':
        return '🐄';
      case 'Kambing':
        return '🐐';
      case 'Domba':
        return '🐑';
      case 'Unggas':
        return '🐓';
      default:
        return '📦';
    }
  }
}

class _TernakCard extends StatelessWidget {
  final String id;
  final String nama;
  final String jenis;
  final int harga;
  final String bobot;
  final String usia;
  final String peternak;
  final String jarak;
  final String image;
  final bool verified;
  const _TernakCard({
    required this.id,
    required this.nama,
    required this.jenis,
    required this.harga,
    required this.bobot,
    required this.usia,
    required this.peternak,
    required this.jarak,
    required this.image,
    required this.verified,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                width: double.infinity,
                height: 160,
                color: AppColors.surfaceContainerLow,
                child: image.isNotEmpty
                    ? image.startsWith('http')
                        ? Image.network(image, fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, color: AppColors.outlineVariant, size: 40))
                        : Image.asset(image, fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported, color: AppColors.outlineVariant, size: 40))
                    : const Icon(Icons.image_not_supported, color: AppColors.outlineVariant, size: 40),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.9), borderRadius: BorderRadius.circular(20)),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.verified, size: 12, color: Colors.white),
                      SizedBox(width: 4),
                      Text('Bebas PMK', style: TextStyle(fontSize: 10, color: Colors.white)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(nama, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 4),
                Text('Rp ${NumberFormat.decimalPattern('id').format(harga)}', style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _Chip(label: bobot),
                    const SizedBox(width: 8),
                    _Chip(label: usia),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 7,
                      backgroundColor: AppColors.primaryContainer,
                      child: Text('KB', style: TextStyle(fontSize: 8, color: Colors.white)),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(peternak, style: Theme.of(context).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis),
                          Text('📍 $jarak dari lokasimu', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.secondary)),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: OutlinedButton(
                    onPressed: () => Navigator.pushNamed(
                      context,
                      AppRoutes.detail,
                      arguments: {
                        'id': id,
                        'nama': nama,
                        'jenis': jenis,
                        'harga': harga,
                        'bobot': bobot,
                        'usia': usia,
                        'peternak': peternak,
                        'jarak': jarak,
                        'image': image,
                        'verified': verified,
                      },
                    ),
                    style: OutlinedButton.styleFrom(foregroundColor: AppColors.primary, side: const BorderSide(color: AppColors.primary)),
                    child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.storefront, size: 18), SizedBox(width: 6), Text('Lihat Detail')]),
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

class _Chip extends StatelessWidget {
  final String label;
  const _Chip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(color: AppColors.surfaceContainerHigh, borderRadius: BorderRadius.circular(8)),
      child: Text(label, style: const TextStyle(fontSize: 10, color: AppColors.onSurfaceVariant)),
    );
  }
}
