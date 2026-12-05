import 'package:bakul_kandang_app/core/auth/auth_service.dart';
import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/services/firestore_service.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PesananScreen extends StatefulWidget {
  const PesananScreen({super.key});

  @override
  State<PesananScreen> createState() => _PesananScreenState();
}

class _PesananScreenState extends State<PesananScreen> {
  final AuthService _auth = AuthService();
  final FirestoreService _firestore = FirestoreService();
  bool _showHistory = false;

  @override
  Widget build(BuildContext context) {
    final userId = _auth.currentUser?.uid;

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Pesanan Saya'),
        backgroundColor: AppColors.surface,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Aktif')),
                ButtonSegment(value: true, label: Text('Riwayat')),
              ],
              selected: {_showHistory},
              onSelectionChanged: (selection) =>
                  setState(() => _showHistory = selection.first),
            ),
          ),
          Expanded(
            child: userId == null
                ? _messageState(
                    icon: Icons.lock_outline,
                    title: 'Masuk untuk melihat pesanan',
                    message: 'Pesanan hanya dapat dilihat oleh akun pembeli.',
                    actionLabel: 'Masuk',
                    onAction: () => Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.login,
                      (route) => false,
                    ),
                  )
                : _buildOrderList(userId),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderList(String userId) {
    return StreamBuilder<QuerySnapshot>(
      stream: _firestore.getOrdersByPembeli(userId),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _messageState(
            icon: Icons.cloud_off,
            title: 'Pesanan belum bisa dimuat',
            message: 'Periksa koneksi lalu coba lagi.',
            actionLabel: 'Coba lagi',
            onAction: () => setState(() {}),
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final orders = snapshot.data?.docs ?? [];
        final visibleOrders = orders.where((order) {
          final data = order.data() as Map<String, dynamic>;
          final status = data['status']?.toString() ?? '';
          final isHistory = status == 'selesai' || status == 'dibatalkan';
          return isHistory == _showHistory;
        }).toList()
          ..sort((first, second) {
            final firstData = first.data() as Map<String, dynamic>;
            final secondData = second.data() as Map<String, dynamic>;
            final firstDate = firstData['createdAt'];
            final secondDate = secondData['createdAt'];
            if (firstDate is Timestamp && secondDate is Timestamp) {
              return secondDate.compareTo(firstDate);
            }
            return 0;
          });

        if (visibleOrders.isEmpty) {
          return _messageState(
            icon: _showHistory ? Icons.history : Icons.receipt_long_outlined,
            title: _showHistory
                ? 'Belum ada riwayat pesanan'
                : 'Belum ada pesanan aktif',
            message: _showHistory
                ? 'Pesanan yang selesai atau dibatalkan akan muncul di sini.'
                : 'Pesanan ternak yang kamu buat akan muncul di sini.',
            actionLabel: 'Jelajahi ternak',
            onAction: () => Navigator.pushNamed(context, AppRoutes.beranda),
          );
        }

        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          itemCount: visibleOrders.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) =>
              _OrderCard(order: visibleOrders[index], firestore: _firestore),
        );
      },
    );
  }

  Widget _messageState({
    required IconData icon,
    required String title,
    required String message,
    required String actionLabel,
    required VoidCallback onAction,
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
            const SizedBox(height: 12),
            FilledButton(onPressed: onAction, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order, required this.firestore});

  final QueryDocumentSnapshot order;
  final FirestoreService firestore;

  @override
  Widget build(BuildContext context) {
    final orderData = order.data() as Map<String, dynamic>;
    final status = orderData['status']?.toString() ?? '';
    final statusLabel = _statusLabel(status);
    final statusColor = status == 'selesai'
        ? AppColors.primary
        : status == 'dibatalkan'
            ? AppColors.error
            : AppColors.secondary;
    final listingId = orderData['listingId']?.toString() ?? '';
    final total = _price(orderData['total']);

    return Container(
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
              Expanded(
                child: Text(
                  'Pesanan #${order.id}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  statusLabel,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (listingId.isEmpty)
            const Text('Informasi listing tidak tersedia.')
          else
            FutureBuilder<DocumentSnapshot>(
              future: firestore.getListing(listingId),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const LinearProgressIndicator();
                }
                if (snapshot.hasError || !snapshot.hasData) {
                  return const Text('Informasi ternak gagal dimuat.');
                }
                final listing = snapshot.data!.data() as Map<String, dynamic>?;
                if (listing == null) {
                  return const Text('Listing ternak sudah tidak tersedia.');
                }
                return Text(
                  listing['nama']?.toString() ?? 'Ternak',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                );
              },
            ),
          const SizedBox(height: 8),
          _OrderInfoRow(
            label: 'Jumlah',
            value: '${orderData['jumlah'] ?? 1} ekor',
          ),
          _OrderInfoRow(
              label: 'Jadwal', value: _value(orderData['tanggalJadwal'])),
          _OrderInfoRow(label: 'Waktu', value: _value(orderData['slot'])),
          _OrderInfoRow(label: 'Total', value: _formatPrice(total)),
          if (orderData['dp'] != null)
            _OrderInfoRow(
              label: 'DP',
              value: _formatPrice(_price(orderData['dp'])),
            ),
        ],
      ),
    );
  }

  static int _price(dynamic value) {
    if (value is num) return value.toInt();
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static String _value(dynamic value) {
    final text = value?.toString().trim() ?? '';
    return text.isEmpty ? 'Belum ditentukan' : text;
  }

  static String _formatPrice(int price) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    ).format(price);
  }

  static String _statusLabel(String status) {
    switch (status) {
      case 'pending_dp':
        return 'Menunggu DP';
      case 'dp_lunas':
        return 'DP dibayar';
      case 'selesai':
        return 'Selesai';
      case 'dibatalkan':
        return 'Dibatalkan';
      default:
        return status.isEmpty ? 'Status tidak diketahui' : status;
    }
  }
}

class _OrderInfoRow extends StatelessWidget {
  const _OrderInfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.onSurfaceVariant,
                    )),
          ),
          Text(value, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
