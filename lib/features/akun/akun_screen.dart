import 'package:bakul_kandang_app/core/auth/auth_service.dart';
import 'package:bakul_kandang_app/core/auth/user_session.dart';
import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AkunScreen extends StatefulWidget {
  const AkunScreen({super.key});

  @override
  State<AkunScreen> createState() => _AkunScreenState();
}

class _AkunScreenState extends State<AkunScreen> {
  final AuthService _auth = AuthService();
  bool _isLoggingOut = false;

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;
    final email = user?.email ?? UserSession.userEmail;
    final name = user?.displayName ??
        (email == null || email.isEmpty ? 'Tamu' : email.split('@').first);
    final role = user == null
        ? 'Tamu'
        : UserSession.isPenjual
            ? 'Peternak'
            : 'Pembeli';

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Akun'),
        backgroundColor: AppColors.surface,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 36,
                  backgroundColor: AppColors.primaryContainer,
                  child: Icon(Icons.person, color: AppColors.primary, size: 36),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(
                        email ?? 'Masuk untuk mengelola akun',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: AppColors.onSurfaceVariant),
                      ),
                      const SizedBox(height: 8),
                      Chip(
                        label: Text(role),
                        visualDensity: VisualDensity.compact,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _MenuItem(
            icon: Icons.badge_outlined,
            label: 'Informasi akun',
            onTap: () => _showAccountInfo(email, role),
          ),
          const _MenuItem(
            icon: Icons.location_on_outlined,
            label: 'Alamat pengiriman',
            available: false,
          ),
          const _MenuItem(
            icon: Icons.payment_outlined,
            label: 'Metode pembayaran',
            available: false,
          ),
          const _MenuItem(
            icon: Icons.notifications_outlined,
            label: 'Notifikasi',
            available: false,
          ),
          _MenuItem(
            icon: Icons.info_outline,
            label: 'Tentang aplikasi',
            onTap: _showAbout,
          ),
          const SizedBox(height: 24),
          if (user == null)
            FilledButton.icon(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.login,
                (route) => false,
              ),
              icon: const Icon(Icons.login),
              label: const Text('Masuk ke akun'),
            )
          else
            OutlinedButton.icon(
              onPressed: _isLoggingOut ? null : _confirmLogout,
              icon: _isLoggingOut
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.logout, color: AppColors.error),
              label: Text(
                _isLoggingOut ? 'Sedang keluar...' : 'Keluar',
                style: const TextStyle(color: AppColors.error),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.error),
              ),
            ),
          const SizedBox(height: 12),
          Text(
            'Beberapa pengaturan akun belum tersedia.',
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmLogout() async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        content: const Text('Kamu perlu masuk kembali untuk melihat pesanan.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Keluar'),
          ),
        ],
      ),
    );
    if (shouldLogout != true || !mounted) return;

    setState(() => _isLoggingOut = true);
    try {
      await _auth.logout();
      if (!mounted) return;
      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.login,
        (route) => false,
      );
    } on FirebaseAuthException catch (error) {
      if (!mounted) return;
      setState(() => _isLoggingOut = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal keluar: ${error.message ?? error.code}')),
      );
    }
  }

  void _showAccountInfo(String? email, String role) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Informasi akun'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Email: ${email ?? 'Belum masuk'}'),
            const SizedBox(height: 8),
            Text('Peran: $role'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  void _showAbout() {
    showAboutDialog(
      context: context,
      applicationName: 'Bakul Kandang',
      applicationVersion: '1.0.0',
      applicationLegalese: 'Aplikasi jual beli ternak.',
    );
  }
}

class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.icon,
    required this.label,
    this.onTap,
    this.available = true,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  final bool available;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color:
            available ? AppColors.onSurfaceVariant : AppColors.outlineVariant,
      ),
      title: Text(label),
      subtitle: available ? null : const Text('Belum tersedia'),
      trailing: available ? const Icon(Icons.chevron_right, size: 18) : null,
      onTap: available ? onTap : null,
      enabled: available,
    );
  }
}
