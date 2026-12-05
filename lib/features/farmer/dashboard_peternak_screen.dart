import 'package:bakul_kandang_app/core/auth/auth_service.dart';
import 'package:bakul_kandang_app/core/auth/user_session.dart';
import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/services/firestore_service.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DashboardPeternakScreen extends StatefulWidget {
  const DashboardPeternakScreen({super.key});

  @override
  State<DashboardPeternakScreen> createState() =>
      _DashboardPeternakScreenState();
}

class _DashboardPeternakScreenState extends State<DashboardPeternakScreen> {
  final AuthService _auth = AuthService();
  final FirestoreService _firestore = FirestoreService();

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Dashboard peternak'),
        backgroundColor: AppColors.surface,
        actions: [
          IconButton(
            tooltip: 'Akun',
            onPressed: () => Navigator.pushNamed(context, AppRoutes.akun),
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      body: user == null || !UserSession.isPenjual
          ? _messageState(
              icon: Icons.lock_outline,
              title: 'Akun peternak diperlukan',
              message:
                  'Masuk menggunakan akun yang memiliki peran peternak untuk melihat listing.',
              actionLabel: 'Kembali ke masuk',
              onAction: () => Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.login,
                (route) => false,
              ),
            )
          : _buildListings(user.uid),
    );
  }

  Widget _buildListings(String userId) {
    return StreamBuilder<QuerySnapshot>(
      stream: _firestore.getListingsByPeternak(userId),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _messageState(
            icon: Icons.cloud_off,
            title: 'Listing belum bisa dimuat',
            message: 'Periksa koneksi lalu coba lagi.',
            actionLabel: 'Coba lagi',
            onAction: () => setState(() {}),
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final listings = snapshot.data?.docs ?? [];
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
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
                    child: Icon(Icons.agriculture, color: AppColors.primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _auth.currentUser?.displayName ??
                              _auth.currentUser?.email ??
                              'Peternak',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '${listings.length} listing ternak',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text('Listing saya', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            if (listings.isEmpty)
              _messageState(
                icon: Icons.inventory_2_outlined,
                title: 'Belum ada listing ternak',
                message:
                    'Listing ternak milik akun ini akan tampil di sini. Pengelolaan listing belum tersedia di aplikasi.',
              )
            else
              ...listings.map((document) {
                final listing = document.data() as Map<String, dynamic>;
                return _ListingCard(
                  data: listing,
                  id: document.id,
                );
              }),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.secondary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: AppColors.secondary),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Saldo, pencairan dana, dan konfirmasi pesanan belum terhubung. Tidak ada saldo transaksi yang ditampilkan.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _messageState({
    required IconData icon,
    required String title,
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: AppColors.secondary),
            const SizedBox(height: 12),
            Text(title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(message, textAlign: TextAlign.center),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 12),
              FilledButton(onPressed: onAction, child: Text(actionLabel)),
            ],
          ],
        ),
      ),
    );
  }
}

class _ListingCard extends StatelessWidget {
  const _ListingCard({required this.data, required this.id});

  final Map<String, dynamic> data;
  final String id;

  @override
  Widget build(BuildContext context) {
    final price = data['harga'];
    final numericPrice = price is num
        ? price.toInt()
        : int.tryParse(price?.toString() ?? '') ?? 0;
    final verified = data['verified'] == true;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    data['nama']?.toString() ?? 'Ternak',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                if (verified)
                  const Icon(Icons.verified,
                      size: 18, color: AppColors.primary),
              ],
            ),
            const SizedBox(height: 4),
            Text(data['jenis']?.toString() ?? 'Jenis belum dicantumkan'),
            const SizedBox(height: 8),
            Text(
              NumberFormat.currency(
                locale: 'id_ID',
                symbol: 'Rp ',
                decimalDigits: 0,
              ).format(numericPrice),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 4),
            Text('ID listing: $id',
                style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
