import 'package:bakul_kandang_app/core/auth/auth_service.dart';
import 'package:bakul_kandang_app/core/auth/user_session.dart';
import 'package:bakul_kandang_app/core/routes/app_routes.dart';
import 'package:bakul_kandang_app/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

class AkunScreen extends StatelessWidget {
  const AkunScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('Akun'),
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.onSurface),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Profile header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.person, color: AppColors.primary, size: 40),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(UserSession.isPenjual ? 'H. Dedi Sutrisno' : 'Pak Joko', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text(UserSession.userEmail ?? 'joko@example.com', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.onSurfaceVariant)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(UserSession.isPenjual ? 'Penjual' : 'Pembeli', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Menu items
          _MenuItem(icon: Icons.person, label: 'Profil Saya', onTap: () => _info(context, UserSession.userEmail ?? 'Belum masuk')),
          _MenuItem(icon: Icons.location_on, label: 'Alamat Pengiriman', onTap: () => _info(context, 'Jl. Kaliurang KM 9.2, Ngaglik, Sleman')),
          _MenuItem(icon: Icons.payment, label: 'Metode Pembayaran', onTap: () => _info(context, 'Virtual Account Mandiri, BCA, BRI, BNI')),
          _MenuItem(icon: Icons.notifications, label: 'Notifikasi', onTap: () => _info(context, 'Belum ada notifikasi baru')),
          _MenuItem(icon: Icons.help, label: 'Bantuan & Dukungan', onTap: () => Navigator.pushNamed(context, AppRoutes.chat)),
          _MenuItem(icon: Icons.info, label: 'Tentang Aplikasi', onTap: () => _info(context, 'Bakul Kandang, pasar ternak dari kandang terpercaya')),
          const SizedBox(height: 24),
          // Logout
          InkWell(
            onTap: () async {
              await AuthService().logout();
              if (context.mounted) Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.error.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.logout, color: AppColors.error, size: 20),
                  const SizedBox(width: 12),
                  Text('Keluar', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.error, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void _info(BuildContext context, String pesan) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _MenuItem({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.onSurfaceVariant),
      title: Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, size: 18, color: AppColors.onSurfaceVariant),
      onTap: onTap,
    );
  }
}
