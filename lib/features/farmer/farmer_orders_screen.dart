import 'package:bakul_kandang_app/core/auth/user_session.dart';
import 'package:bakul_kandang_app/core/services/firestore_service.dart';
import 'package:flutter/material.dart';

class FarmerOrdersScreen extends StatelessWidget {
  const FarmerOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = UserSession.uid;
    return Scaffold(
      appBar: AppBar(title: const Text('Pesanan Masuk')),
      body: uid == null
          ? const Center(child: Text('Sesi peternak tidak ditemukan'))
          : StreamBuilder(
              stream: FirestoreService().getOrdersByPeternak(uid),
              builder: (context, snapshot) {
                if (snapshot.hasError) return const Center(child: Text('Firestore belum aktif atau akses ditolak'));
                if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                final docs = snapshot.data!.docs;
                if (docs.isEmpty) return const Center(child: Text('Belum ada pesanan masuk'));
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final doc = docs[index];
                    final data = doc.data() as Map<String, dynamic>;
                    final status = data['status']?.toString() ?? 'pending';
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('Order ${doc.id}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          Text('Pembeli: ${data['pembeliId'] ?? '-'}'),
                          Text('Total: Rp ${data['total'] ?? 0}'),
                          Text('Jadwal: ${data['tanggalJadwal'] ?? '-'} • ${data['slot'] ?? '-'}'),
                          const SizedBox(height: 8),
                          Text('Status: $status'),
                          const SizedBox(height: 10),
                          if (status == 'pending_dp' || status == 'dp_lunas')
                            Row(children: [
                              Expanded(child: OutlinedButton(onPressed: () => _update(context, doc.id, 'dibatalkan'), child: const Text('Tolak'))),
                              const SizedBox(width: 8),
                              Expanded(child: ElevatedButton(onPressed: () => _update(context, doc.id, 'diterima'), child: const Text('Terima'))),
                            ]),
                        ]),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }

  Future<void> _update(BuildContext context, String id, String status) async {
    try {
      await FirestoreService().updateOrderStatus(id, status);
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Pesanan $status')));
    } catch (_) {
      if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Gagal memperbarui pesanan')));
    }
  }
}
