import 'dart:async';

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
  int _currentIndex = 0;
  String _selectedKategori = 'Semua';
  String _searchQuery = '';
  String _location = 'Sleman, D.I. Yogyakarta';
  String _sortOrder = 'nearest';
  final TextEditingController _searchController = TextEditingController();
  final FirestoreService _firestore = FirestoreService();
  late Stream<QuerySnapshot> _listingsStream;
  Timer? _loadingTimer;
  bool _hasListingsSnapshot = false;
  bool _loadingTimedOut = false;

  final List<String> _kategori = [
    'Semua',
    'Sapi',
    'Kambing',
    'Domba',
    'Unggas'
  ];

  @override
  void initState() {
    super.initState();
    _listingsStream = _firestore.getListings();
    _startLoadingTimer();
  }

  @override
  void dispose() {
    _loadingTimer?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _startLoadingTimer() {
    _loadingTimer?.cancel();
    _loadingTimer = Timer(const Duration(seconds: 15), () {
      if (mounted && !_hasListingsSnapshot) {
        setState(() => _loadingTimedOut = true);
      }
    });
  }

  void _retryListings() {
    setState(() {
      _hasListingsSnapshot = false;
      _loadingTimedOut = false;
      _listingsStream = _firestore.getListings();
    });
    _startLoadingTimer();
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Mau cari ternak apa?',
                                style:
                                    Theme.of(context).textTheme.headlineLarge),
                            Text('Pilih kategori atau cari berdasarkan nama.',
                                style: Theme.of(context).textTheme.bodyMedium),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20)),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.circle,
                                size: 8, color: AppColors.primary),
                            SizedBox(width: 6),
                            Text('Pasar Buka',
                                style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.onSurfaceVariant)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                        color: AppColors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(16)),
                    child: Row(
                      children: [
                        const Icon(Icons.location_on,
                            size: 18, color: AppColors.secondary),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        TextButton(
                          onPressed: _editLocation,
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
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText:
                                'Cari sapi Limousin, kambing PE, domba...',
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: _searchQuery.isEmpty
                                ? null
                                : IconButton(
                                    tooltip: 'Hapus pencarian',
                                    onPressed: () {
                                      _searchController.clear();
                                      setState(() => _searchQuery = '');
                                    },
                                    icon: const Icon(Icons.close),
                                  ),
                            filled: true,
                            fillColor: AppColors.surfaceContainerLowest,
                            border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(24),
                                borderSide: BorderSide.none),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                          ),
                          onChanged: (value) =>
                              setState(() => _searchQuery = value.trim()),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filled(
                        tooltip: 'Urutkan ternak',
                        onPressed: _showSortOptions,
                        style: IconButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          minimumSize: const Size(48, 48),
                        ),
                        icon: const Icon(Icons.tune),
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
                      Text('Pilih Jenis Ternak',
                          style: Theme.of(context).textTheme.titleMedium),
                      Text(
                        _searchQuery.isEmpty
                            ? 'Pilih untuk menyaring'
                            : 'Hasil pencarian',
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: AppColors.secondary),
                      ),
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
                          child: FilterChip(
                            label: Text('${_emoji(kategori)} $kategori'),
                            selected: isSelected,
                            onSelected: (_) =>
                                setState(() => _selectedKategori = kategori),
                            backgroundColor: AppColors.surfaceContainerLow,
                            selectedColor: AppColors.primary,
                            labelStyle: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.onSurfaceVariant,
                              fontWeight: FontWeight.w600,
                            ),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(9999)),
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
                decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(20)),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.verified_user,
                          color: AppColors.primary, size: 28),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Utamakan ternak terverifikasi',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(color: AppColors.primary),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                    color: AppColors.secondary
                                        .withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(6)),
                                child: const Text('Tips',
                                    style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.secondary)),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                              'Cek informasi kesehatan dan dokumen di halaman detail.',
                              style: Theme.of(context).textTheme.bodySmall),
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
                  Text('Ternak Siap Kirim',
                      style: Theme.of(context).textTheme.headlineMedium),
                  TextButton(
                    onPressed: _showSortOptions,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_sortLabel),
                        const Icon(Icons.expand_more, size: 16)
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Expanded(child: _buildListings()),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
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
                BottomNavigationBarItem(
                    icon: Icon(Icons.cottage), label: 'Beranda'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.inventory_2), label: 'Pesanan'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.confirmation_number), label: 'Voucher'),
                BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.person), label: 'Akun'),
              ]
            : const [
                BottomNavigationBarItem(
                    icon: Icon(Icons.cottage), label: 'Beranda'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.inventory_2), label: 'Pesanan'),
                BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
                BottomNavigationBarItem(
                    icon: Icon(Icons.person), label: 'Akun'),
              ],
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.onSurfaceVariant,
      ),
    );
  }

  Widget _buildListings() {
    return StreamBuilder<QuerySnapshot>(
      stream: _listingsStream,
      builder: (context, snapshot) {
        final waitingForServerSnapshot = snapshot.hasData &&
            snapshot.data!.metadata.isFromCache &&
            snapshot.data!.docs.isEmpty &&
            !_hasListingsSnapshot;
        if (snapshot.hasData &&
            !waitingForServerSnapshot &&
            !_hasListingsSnapshot) {
          _hasListingsSnapshot = true;
          _loadingTimedOut = false;
          _loadingTimer?.cancel();
        }
        if (snapshot.hasError) {
          _loadingTimer?.cancel();
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_off, size: 40),
                  const SizedBox(height: 8),
                  const Text('Daftar ternak belum bisa dimuat.'),
                  TextButton(
                    onPressed: _retryListings,
                    child: const Text('Coba lagi'),
                  ),
                ],
              ),
            ),
          );
        }
        if (waitingForServerSnapshot ||
            (snapshot.connectionState == ConnectionState.waiting &&
                !snapshot.hasData)) {
          if (_loadingTimedOut) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.cloud_off, size: 40),
                    const SizedBox(height: 8),
                    const Text('Koneksi daftar ternak terlalu lama.'),
                    TextButton(
                      onPressed: _retryListings,
                      child: const Text('Coba lagi'),
                    ),
                  ],
                ),
              ),
            );
          }
          return const Center(child: CircularProgressIndicator());
        }

        final docs = snapshot.data?.docs ?? [];
        final filteredDocs = docs.where((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final jenis = data['jenis']?.toString().toLowerCase().trim() ?? '';
          final kategori = _selectedKategori.toLowerCase();
          final matchesCategory =
              kategori == 'semua' || jenis.startsWith(kategori);
          final query = _searchQuery.toLowerCase();
          final searchableText = [
            data['nama'],
            data['jenis'],
            data['peternak'],
          ].map((value) => value?.toString() ?? '').join(' ').toLowerCase();
          return matchesCategory &&
              (query.isEmpty || searchableText.contains(query));
        }).toList();

        filteredDocs.sort((a, b) {
          final first = a.data() as Map<String, dynamic>;
          final second = b.data() as Map<String, dynamic>;
          switch (_sortOrder) {
            case 'priceAscending':
              return _price(first).compareTo(_price(second));
            case 'priceDescending':
              return _price(second).compareTo(_price(first));
            default:
              return _distance(first).compareTo(_distance(second));
          }
        });

        if (filteredDocs.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.search_off, size: 40),
                  const SizedBox(height: 8),
                  Text(docs.isEmpty
                      ? 'Belum ada ternak yang tersedia.'
                      : 'Ternak tidak ditemukan.'),
                  if (_searchQuery.isNotEmpty || _selectedKategori != 'Semua')
                    TextButton(
                      onPressed: () {
                        _searchController.clear();
                        setState(() {
                          _searchQuery = '';
                          _selectedKategori = 'Semua';
                        });
                      },
                      child: const Text('Tampilkan semua ternak'),
                    ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: filteredDocs.length,
          itemBuilder: (context, index) {
            final doc = filteredDocs[index];
            final data = doc.data() as Map<String, dynamic>;
            return _TernakCard(
              id: doc.id,
              nama: data['nama']?.toString() ?? 'Ternak',
              jenis: data['jenis']?.toString() ?? '',
              harga: _price(data),
              bobot: data['bobot']?.toString() ?? '',
              usia: data['usia']?.toString() ?? '',
              peternak: data['peternak']?.toString() ?? 'Peternak',
              jarak: data['jarak']?.toString() ?? '',
              image: data['image']?.toString() ?? '',
              verified: data['verified'] == true,
              listing: data,
            );
          },
        );
      },
    );
  }

  int _price(Map<String, dynamic> data) {
    final value = data['harga'];
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  double _distance(Map<String, dynamic> data) {
    final value = data['jarak']?.toString() ?? '';
    final match = RegExp(r'\d+(?:[.,]\d+)?').firstMatch(value);
    if (match == null) return double.infinity;
    return double.tryParse(match.group(0)!.replaceAll(',', '.')) ??
        double.infinity;
  }

  String get _sortLabel {
    switch (_sortOrder) {
      case 'priceAscending':
        return 'Harga terendah';
      case 'priceDescending':
        return 'Harga tertinggi';
      default:
        return 'Jarak tercatat';
    }
  }

  Future<void> _showSortOptions() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const ListTile(
              title: Text('Urutkan ternak'),
              subtitle: Text('Pilih urutan yang paling membantu'),
            ),
            _sortOption(context, 'nearest', 'Jarak pada listing'),
            _sortOption(context, 'priceAscending', 'Harga terendah'),
            _sortOption(context, 'priceDescending', 'Harga tertinggi'),
          ],
        ),
      ),
    );
    if (selected != null && mounted) {
      setState(() => _sortOrder = selected);
    }
  }

  Widget _sortOption(BuildContext context, String value, String label) {
    return ListTile(
      leading: Icon(
        _sortOrder == value
            ? Icons.radio_button_checked
            : Icons.circle_outlined,
        color: _sortOrder == value ? AppColors.primary : null,
      ),
      title: Text(label),
      onTap: () => Navigator.pop(context, value),
    );
  }

  Future<void> _editLocation() async {
    final controller = TextEditingController(text: _location);
    final location = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Lokasi pengiriman'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Kota atau kecamatan',
            hintText: 'Contoh: Sleman, Yogyakarta',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (location != null && location.isNotEmpty && mounted) {
      setState(() => _location = location);
    }
  }

  String _emoji(String kategori) {
    switch (kategori) {
      case 'Semua':
        return '🐾';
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
  final Map<String, dynamic> listing;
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
    required this.listing,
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
                        ? Image.network(
                            image,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.image_not_supported,
                              color: AppColors.outlineVariant,
                              size: 40,
                            ),
                          )
                        : Image.asset(
                            image,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => const Icon(
                              Icons.image_not_supported,
                              color: AppColors.outlineVariant,
                              size: 40,
                            ),
                          )
                    : const Icon(Icons.image_not_supported,
                        color: AppColors.outlineVariant, size: 40),
              ),
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.9),
                      borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        verified ? Icons.verified : Icons.pets,
                        size: 12,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        verified ? 'Terverifikasi' : 'Ternak tersedia',
                        style:
                            const TextStyle(fontSize: 10, color: Colors.white),
                      ),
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
                Row(
                  children: [
                    Expanded(
                      child: Text(nama,
                          style: Theme.of(context).textTheme.headlineSmall),
                    ),
                    Text(
                        NumberFormat.currency(
                                locale: 'id_ID',
                                symbol: 'Rp ',
                                decimalDigits: 0)
                            .format(harga),
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(
                                color: AppColors.primary,
                                fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    if (bobot.isNotEmpty) _Chip(label: bobot),
                    if (bobot.isNotEmpty && usia.isNotEmpty)
                      const SizedBox(width: 8),
                    if (usia.isNotEmpty) _Chip(label: usia),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 7,
                      backgroundColor: AppColors.primaryContainer,
                      child: Text(
                          peternak.isNotEmpty
                              ? peternak.characters.first.toUpperCase()
                              : 'P',
                          style: const TextStyle(
                              fontSize: 8, color: Colors.white)),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(peternak,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(fontWeight: FontWeight.bold)),
                              const SizedBox(width: 6),
                              if (verified)
                                const Icon(Icons.verified,
                                    size: 14, color: AppColors.primary),
                            ],
                          ),
                          Text('📍 $jarak dari lokasimu',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.secondary)),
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
                        context, AppRoutes.detail,
                        arguments: <String, dynamic>{
                          ...listing,
                          'id': id,
                        }),
                    style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primary,
                        side: const BorderSide(color: AppColors.primary)),
                    child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.storefront, size: 18),
                          SizedBox(width: 6),
                          Text('Lihat Detail')
                        ]),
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
      decoration: BoxDecoration(
          color: AppColors.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(8)),
      child: Text(label,
          style:
              const TextStyle(fontSize: 10, color: AppColors.onSurfaceVariant)),
    );
  }
}
