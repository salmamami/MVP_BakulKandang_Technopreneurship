import 'package:bakul_kandang_app/core/auth/user_session.dart';
import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:bakul_kandang_app/core/services/firestore_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int _tab = 0;
  final FirestoreService _firestore = FirestoreService();

  void _info(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  void _logout() {
    UserSession.logout();
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Admin Bakul Kandang'),
        backgroundColor: AppColors.surface,
        actions: [
          IconButton(
            tooltip: 'Keluar',
            onPressed: _logout,
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          _AdminTabs(selected: _tab, onChanged: (value) => setState(() => _tab = value)),
          Expanded(child: _content()),
        ],
      ),
    );
  }

  Widget _content() {
    switch (_tab) {
      case 1:
        return _listings();
      case 2:
        return _users();
      case 3:
        return _orders();
      default:
        return _overview();
    }
  }

  Widget _overview() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _firestore.getAdminListings(),
      builder: (context, listings) {
        return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: _firestore.getAdminUsers(),
          builder: (context, users) {
            final listingDocs = listings.data?.docs ?? [];
            final userDocs = users.data?.docs ?? [];
            final pendingListings = listingDocs.where((d) => d.data()['adminStatus'] == null).length;
            final pendingUsers = userDocs.where((d) => d.data()['adminStatus'] == null && d.data()['role'] == 'penjual').length;
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text('Ringkasan operasi', style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 4),
                Text('Pantau aktivitas marketplace dan tindak lanjuti item yang menunggu.', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 20),
                Row(children: [Expanded(child: _Metric(label: 'Listing aktif', value: '${listingDocs.where((d) => d.data()['verified'] == true).length}', icon: Icons.storefront)), const SizedBox(width: 10), Expanded(child: _Metric(label: 'Pesanan', value: 'live', icon: Icons.receipt_long))]),
                const SizedBox(height: 10),
                Row(children: [Expanded(child: _Metric(label: 'Menunggu verifikasi', value: '$pendingListings', icon: Icons.fact_check)), const SizedBox(width: 10), Expanded(child: _Metric(label: 'Peternak perlu cek', value: '$pendingUsers', icon: Icons.people_alt))]),
                const SizedBox(height: 24),
                _SectionTitle(title: 'Perlu tindakan', action: 'Lihat listing', onTap: () => setState(() => _tab = 1)),
                const SizedBox(height: 8),
                if (pendingListings == 0 && pendingUsers == 0) const _EmptyState(text: 'Tidak ada item menunggu tindakan'),
                if (pendingListings > 0) _ActionRow(icon: Icons.storefront, title: '$pendingListings listing menunggu verifikasi', subtitle: 'Buka tab Listing', onTap: () => setState(() => _tab = 1)),
                if (pendingUsers > 0) _ActionRow(icon: Icons.person_search, title: '$pendingUsers akun menunggu verifikasi', subtitle: 'Buka tab Pengguna', onTap: () => setState(() => _tab = 2)),
              ],
            );
          },
        );
      },
    );
  }

  Widget _listings() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _firestore.getAdminListings(),
      builder: (context, snapshot) {
        final docs = snapshot.data?.docs ?? [];
        final pending = docs.where((d) => d.data()['adminStatus'] == null).toList();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _SectionTitle(title: 'Verifikasi listing', action: '${pending.length} menunggu'),
            const SizedBox(height: 12),
            if (snapshot.hasError)
              const _EmptyState(text: 'Firestore belum aktif atau akses ditolak')
            else if (pending.isEmpty)
              const _EmptyState(text: 'Semua listing sudah ditinjau')
            else
              ...pending.map((doc) {
                final data = doc.data();
                return _ReviewRow(
                  icon: Icons.pets,
                  title: data['nama']?.toString() ?? doc.id,
                  subtitle: '${data['peternak'] ?? 'Peternak'} • ${data['jenis'] ?? '-'} • Rp ${data['harga'] ?? 0}',
                  onApprove: () => _firestore.reviewListing(doc.id, true).then((_) => _info('Listing disetujui')).catchError((_) => _info('Gagal menyimpan keputusan')),
                  onReject: () => _firestore.reviewListing(doc.id, false).then((_) => _info('Listing ditolak')).catchError((_) => _info('Gagal menyimpan keputusan')),
                );
              }),
          ],
        );
      },
    );
  }

  Widget _users() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _firestore.getAdminUsers(),
      builder: (context, snapshot) {
        final docs = snapshot.data?.docs ?? [];
        final pending = docs.where((d) => d.data()['adminStatus'] == null && d.data()['role'] == 'penjual').toList();
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _SectionTitle(title: 'Verifikasi akun peternak', action: '${pending.length} menunggu'),
            const SizedBox(height: 12),
            if (snapshot.hasError)
              const _EmptyState(text: 'Firestore belum aktif atau akses ditolak')
            else if (pending.isEmpty)
              const _EmptyState(text: 'Tidak ada akun menunggu verifikasi')
            else
              ...pending.map((doc) {
                final data = doc.data();
                return _ReviewRow(
                  icon: Icons.person,
                  title: data['nama']?.toString() ?? data['email']?.toString() ?? doc.id,
                  subtitle: 'Peternak • ${data['lokasiPeternakan'] ?? 'Dokumen belum ditinjau'}',
                  onApprove: () => _firestore.reviewUser(doc.id, true).then((_) => _info('Akun disetujui')).catchError((_) => _info('Gagal menyimpan keputusan')),
                  onReject: () => _firestore.reviewUser(doc.id, false).then((_) => _info('Akun ditolak')).catchError((_) => _info('Gagal menyimpan keputusan')),
                );
              }),
            const SizedBox(height: 24),
            _SectionTitle(title: 'Pengguna terdaftar', action: '${docs.length} akun'),
            const SizedBox(height: 8),
            ...docs.take(10).map((doc) {
              final data = doc.data();
              return _InfoRow(title: data['nama']?.toString() ?? data['email']?.toString() ?? doc.id, subtitle: '${data['role'] ?? 'Pengguna'} • ${data['adminStatus'] ?? 'Belum ditinjau'}');
            }),
          ],
        );
      },
    );
  }

  Widget _orders() {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _firestore.getAdminOrders(),
      builder: (context, snapshot) {
        final docs = snapshot.data?.docs ?? [];
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _SectionTitle(title: 'Pesanan terbaru', action: '${docs.length} tersimpan'),
            const SizedBox(height: 12),
            if (snapshot.hasError)
              const _EmptyState(text: 'Firestore belum aktif atau akses ditolak')
            else if (docs.isEmpty)
              const _EmptyState(text: 'Belum ada pesanan tersimpan')
            else
              ...docs.take(20).map((doc) {
                final data = doc.data();
                return _InfoRow(title: doc.id, subtitle: '${data['status'] ?? 'Belum ada status'} • Pembeli ${data['pembeliId'] ?? '-'}', trailing: 'Rp ${data['total'] ?? 0}');
              }),
          ],
        );
      },
    );
  }
}

class _AdminTabs extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onChanged;

  const _AdminTabs({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    const labels = ['Ringkasan', 'Listing', 'Pengguna', 'Pesanan'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            ChoiceChip(
              label: Text(labels[i]),
              selected: selected == i,
              showCheckmark: false,
              onSelected: (_) => onChanged(i),
            ),
            if (i < labels.length - 1) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _Metric({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                Text(label, style: Theme.of(context).textTheme.bodySmall, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final String action;
  final VoidCallback? onTap;

  const _SectionTitle({required this.title, required this.action, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold))),
        if (onTap != null)
          TextButton(onPressed: onTap, child: Text(action))
        else
          Text(action, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.secondary)),
      ],
    );
  }
}

class _ActionRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionRow({required this.icon, required this.title, required this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.bold)), Text(subtitle, style: Theme.of(context).textTheme.bodySmall)])),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onApprove;
  final VoidCallback onReject;

  const _ReviewRow({required this.icon, required this.title, required this.subtitle, required this.onApprove, required this.onReject});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.surfaceContainerLowest, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [Icon(icon, color: AppColors.primary), const SizedBox(width: 10), Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)))]),
          const SizedBox(height: 4),
          Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: OutlinedButton(onPressed: onReject, child: const Text('Tolak'))),
              const SizedBox(width: 8),
              Expanded(child: ElevatedButton(onPressed: onApprove, child: const Text('Setujui'))),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? trailing;

  const _InfoRow({required this.title, required this.subtitle, this.trailing});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.description_outlined, color: AppColors.primary),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: trailing == null ? null : Text(trailing!, style: const TextStyle(fontWeight: FontWeight.bold)),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String text;
  const _EmptyState({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Center(child: Text(text, style: Theme.of(context).textTheme.bodyMedium)),
    );
  }
}
