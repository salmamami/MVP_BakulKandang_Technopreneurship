import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<({String pesan, String waktu})> _terkirim = [];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _kirim() {
    final teks = _controller.text.trim();
    if (teks.isEmpty) return;
    final now = TimeOfDay.now();
    final waktu =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    setState(() {
      _terkirim.insert(0, (pesan: teks, waktu: waktu));
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Chat'),
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari chat...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.surfaceContainerLowest,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
          ),
          // Chat list
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                for (final m in _terkirim) ...[
                  _ChatItem(
                    nama: 'Anda',
                    pesan: m.pesan,
                    waktu: m.waktu,
                    avatar: 'AK',
                    unread: 0,
                  ),
                  const SizedBox(height: 12),
                ],
                _ChatItem(
                  nama: 'Pak Joko Santoso',
                  pesan: 'Ternak sudah siap diambil sesuai jadwal.',
                  waktu: '09:15',
                  avatar: 'KB',
                  unread: 2,
                ),
                const SizedBox(height: 12),
                _ChatItem(
                  nama: 'Admin Bakul Kandang',
                  pesan: 'Pembayaran DP Anda telah terverifikasi.',
                  waktu: 'Yesterday',
                  avatar: 'BK',
                  unread: 0,
                ),
                const SizedBox(height: 12),
                _ChatItem(
                  nama: 'Mas Anton (Pendamping)',
                  pesan: 'Butuh bantuan verifikasi SKKH?',
                  waktu: '2 days ago',
                  avatar: 'MA',
                  unread: 0,
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface.withOpacity(0.95),
          border: const Border(top: BorderSide(color: AppColors.outlineVariant)),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _kirim(),
                decoration: InputDecoration(
                  hintText: 'Ketik pesan...',
                  prefixIcon: const Icon(Icons.emoji_emotions, size: 20),
                  suffixIcon: const Icon(Icons.attach_file, size: 20),
                  filled: true,
                  fillColor: AppColors.surfaceContainerLow,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: _kirim,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.send, color: Colors.white, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatItem extends StatelessWidget {
  final String nama;
  final String pesan;
  final String waktu;
  final String avatar;
  final int unread;
  const _ChatItem({required this.nama, required this.pesan, required this.waktu, required this.avatar, this.unread = 0});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.primaryContainer,
        child: Text(avatar, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
      ),
      title: Text(nama, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(pesan, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.onSurfaceVariant), maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(waktu, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.onSurfaceVariant)),
          if (unread > 0)
            Container(
              margin: const EdgeInsets.only(top: 4),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
              child: Text('$unread', style: const TextStyle(fontSize: 10, color: Colors.white)),
            ),
        ],
      ),
      onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan))),
    );
  }
}
